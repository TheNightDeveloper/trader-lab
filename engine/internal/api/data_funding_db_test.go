package api

import (
	"fmt"
	"net/http"
	"strconv"
	"strings"
	"sync/atomic"
	"testing"
	"time"

	"connectrpc.com/connect"
	"github.com/stretchr/testify/require"

	"tradinglab/engine/internal/clock"
	"tradinglab/engine/internal/data"
	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/gen/lab/v1/labv1connect"
	"tradinglab/engine/internal/store/db"
	"tradinglab/engine/internal/store/storetest"
)

func TestVerifyPerpetualFundingPublishesMatchedVersion(t *testing.T) {
	st := storetest.Open(t)
	ctx := t.Context()
	from := time.Date(2024, 2, 1, 0, 0, 0, 0, time.UTC)
	to := from.AddDate(0, 1, 0)
	id := strings.Repeat("a", 64)
	const count = 29 * 3
	archive := db.InsertPerpetualMonthParams{
		ID: id, Instrument: data.BinanceUSDMBTC, RangeFrom: from, RangeTo: to,
		LastSha: "last", MarkSha: "mark", FundingSha: "funding",
		MinuteCount: 29 * 1440, FundingCount: count,
	}
	_, err := st.InsertPerpetualMonth(ctx, archive)
	require.NoError(t, err)

	var payload []string
	var funding []db.CopyPerpetualFundingRatesParams
	for at := from; at.Before(to); at = at.Add(8 * time.Hour) {
		funding = append(funding, db.CopyPerpetualFundingRatesParams{MonthID: id, ReportedAt: at, Rate: 10000, IntervalHours: 8})
		payload = append(payload, fmt.Sprintf(`{"symbol":"BTCUSDT","fundingTime":%d,"fundingRate":"0.0001","markPrice":"42290.12345678"}`,
			at.Add(time.Millisecond).UnixMilli()))
	}
	_, err = st.CopyPerpetualFundingRates(ctx, funding)
	require.NoError(t, err)
	var partial atomic.Bool
	source := serve(t, func(mux *http.ServeMux) {
		mux.HandleFunc("/fapi/v1/fundingRate", func(w http.ResponseWriter, r *http.Request) {
			query := r.URL.Query()
			if query.Get("symbol") != "BTCUSDT" || query.Get("limit") != "1000" ||
				query.Get("startTime") != strconv.FormatInt(from.Add(-time.Second).UnixMilli(), 10) ||
				query.Get("endTime") != strconv.FormatInt(to.Add(-time.Second-time.Millisecond).UnixMilli(), 10) {
				http.Error(w, "wrong funding history parameters", http.StatusBadRequest)
				return
			}
			rows := payload
			if partial.Load() {
				rows = payload[:len(payload)-1]
			}
			_, _ = fmt.Fprint(w, "["+strings.Join(rows, ",")+"]")
		})
	})
	handler := &Data{
		Store: st, Clock: clock.NewVirtual(now),
		Importer: data.Importer{Store: st, FuturesBaseURL: source.URL, HTTP: source.Client()},
	}
	server := serve(t, func(mux *http.ServeMux) { mux.Handle(labv1connect.NewDataServiceHandler(handler)) })
	client := labv1connect.NewDataServiceClient(server.Client(), server.URL)
	read := func() *labv1.GetPerpetualMonthResponse {
		t.Helper()
		res, err := client.GetPerpetualMonth(ctx, connect.NewRequest(&labv1.GetPerpetualMonthRequest{Month: "2024-02"}))
		require.NoError(t, err)
		return res.Msg
	}
	verify := func(id string) (*connect.Response[labv1.VerifyPerpetualFundingResponse], error) {
		return client.VerifyPerpetualFunding(ctx, connect.NewRequest(&labv1.VerifyPerpetualFundingRequest{ArchiveId: id}))
	}
	require.Nil(t, read().GetFundingEvidence())
	_, err = verify("invalid")
	require.Equal(t, connect.CodeInvalidArgument, code(err))
	_, err = verify(strings.Repeat("b", 64))
	require.Equal(t, connect.CodeNotFound, code(err))

	res, err := verify(id)
	require.NoError(t, err)
	evidence := res.Msg.GetFundingEvidence()
	require.Len(t, evidence.GetId(), 64)
	require.Len(t, evidence.GetSourceSha256(), 64)
	require.EqualValues(t, count, evidence.GetSettlementCount())
	retry, err := verify(id)
	require.NoError(t, err)
	require.Equal(t, evidence.GetId(), retry.Msg.GetFundingEvidence().GetId())
	var children int
	var mark int64
	var firstTime time.Time
	require.NoError(t, st.Pool.QueryRow(ctx,
		"SELECT count(*), min(mark), min(settled_at) FROM perpetual_funding_settlements WHERE evidence_id = $1", evidence.GetId(),
	).Scan(&children, &mark, &firstTime))
	require.Equal(t, count, children)
	require.EqualValues(t, 4229012345678, mark)
	require.Equal(t, from.Add(time.Millisecond).UnixMilli(), firstTime.UnixMilli())

	partial.Store(true)
	_, err = verify(id)
	require.Equal(t, connect.CodeFailedPrecondition, code(err))
	after := read()
	require.Equal(t, evidence.GetId(), after.GetFundingEvidence().GetId())
	require.Contains(t, after.GetReplayRestriction(), "مارجین")

	archive.ID = strings.Repeat("c", 64)
	_, err = st.InsertPerpetualMonth(ctx, archive)
	require.NoError(t, err)
	corrected := read()
	require.Equal(t, archive.ID, corrected.GetArchive().GetId())
	require.Nil(t, corrected.GetFundingEvidence())
	require.Contains(t, corrected.GetReplayRestriction(), "Mark")
}
