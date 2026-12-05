package api

import (
	"net/http"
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

func TestPerpetualMonthCatalog(t *testing.T) {
	st := storetest.Open(t)
	ctx := t.Context()
	source := serve(t)
	handler := &Data{
		Store: st, Clock: clock.NewVirtual(now),
		Importer: data.Importer{Store: st, BaseURL: source.URL, HTTP: source.Client()},
	}
	srv := serve(t, func(mux *http.ServeMux) { mux.Handle(labv1connect.NewDataServiceHandler(handler)) })
	client := labv1connect.NewDataServiceClient(srv.Client(), srv.URL)
	req := func(month string) *connect.Request[labv1.GetPerpetualMonthRequest] {
		return connect.NewRequest(&labv1.GetPerpetualMonthRequest{Month: month})
	}
	for _, month := range []string{"2024-3", "2024-03", "2024-04"} {
		_, err := client.GetPerpetualMonth(ctx, req(month))
		require.Equal(t, connect.CodeInvalidArgument, code(err))
	}
	_, err := client.ImportPerpetualMonth(ctx, connect.NewRequest(&labv1.ImportPerpetualMonthRequest{Month: "2024-03"}))
	require.Equal(t, connect.CodeInvalidArgument, code(err))
	_, err = client.ImportPerpetualMonth(ctx, connect.NewRequest(&labv1.ImportPerpetualMonthRequest{Month: "2024-01"}))
	require.Equal(t, connect.CodeFailedPrecondition, code(err))
	absent, err := client.GetPerpetualMonth(ctx, req("2024-02"))
	require.NoError(t, err)
	require.Nil(t, absent.Msg.GetArchive())

	from := time.Date(2024, 2, 1, 0, 0, 0, 0, time.UTC)
	to := from.AddDate(0, 1, 0)
	row, err := st.InsertPerpetualMonth(ctx, db.InsertPerpetualMonthParams{
		ID: "fixture", Instrument: data.BinanceUSDMBTC, RangeFrom: from, RangeTo: to,
		LastSha: "last-checksum", MarkSha: "mark-checksum", FundingSha: "funding-checksum",
		MinuteCount: 29 * 1440, FundingCount: 87,
	})
	require.NoError(t, err)
	close := from.AddDate(0, 0, 1)
	_, err = st.CopyPerpetualMinutes(ctx, []db.CopyPerpetualMinutesParams{
		{MonthID: row.ID, OpenTime: from, AvailableAt: from.Add(time.Minute), LastC: 5, MarkC: 6},
		{MonthID: row.ID, OpenTime: close.Add(-time.Minute), AvailableAt: close, LastC: 10000000000, MarkC: 9900000000},
	})
	require.NoError(t, err)
	result, err := client.GetPerpetualMonth(ctx, req("2024-02"))
	require.NoError(t, err)
	require.Equal(t, data.BinanceUSDMBTC, result.Msg.GetArchive().GetInstrument())
	require.EqualValues(t, 29*1440, result.Msg.GetArchive().GetMinutesPerSeries())
	require.Equal(t, "mark-checksum", result.Msg.GetArchive().GetMarkSha256())
	require.NotEmpty(t, result.Msg.GetReplayRestriction())
	require.Len(t, result.Msg.GetDailyCloses(), 1)
	require.Equal(t, close.UnixMilli(), result.Msg.GetDailyCloses()[0].GetClosedAtUnixMs())
	require.Equal(t, "10000000000", result.Msg.GetDailyCloses()[0].GetLast().GetUnits())
	require.Equal(t, "9900000000", result.Msg.GetDailyCloses()[0].GetMark().GetUnits())
	require.Nil(t, result.Msg.GetMarginSchedule(), "February is outside the reviewed window")

	january := from.AddDate(0, -1, 0)
	historical, err := st.InsertPerpetualMonth(ctx, db.InsertPerpetualMonthParams{
		ID: "january", Instrument: data.BinanceUSDMBTC, RangeFrom: january, RangeTo: from,
		LastSha: "last-checksum", MarkSha: "mark-checksum", FundingSha: "funding-checksum",
		MinuteCount: 31 * 1440, FundingCount: 93,
	})
	require.NoError(t, err)
	withMargin, err := client.GetPerpetualMonth(ctx, req("2024-01"))
	require.NoError(t, err)
	schedule := withMargin.Msg.GetMarginSchedule()
	require.NotNil(t, schedule)
	require.Len(t, schedule.GetRevision(), 64)
	require.Len(t, schedule.GetSources(), 2)
	require.Equal(t, january.UnixMilli(), schedule.GetFromUnixMs())
	require.Equal(t, from.UnixMilli(), schedule.GetUntilUnixMs())
	tiers := schedule.GetTiers()
	require.Len(t, tiers, 10)
	require.Equal(t, "5000000000000", tiers[0].GetNotionalCap().GetUnits())
	require.EqualValues(t, 125, tiers[0].GetMaxInitialLeverage())
	require.Equal(t, "4000", tiers[0].GetMaintenanceRate().GetUnits())
	require.Equal(t, "20000000000", tiers[0].GetMarginAtCap().GetUnits())
	require.Equal(t, "برای بک‌تست دقیق، قیمت Mark در تسویه‌های Funding لازم است", withMargin.Msg.GetReplayRestriction())

	_, err = st.InsertPerpetualFundingEvidence(ctx, db.InsertPerpetualFundingEvidenceParams{
		ID: "january-funding", MonthID: historical.ID, SourceSha: "funding-source-checksum", SettlementCount: historical.FundingCount,
	})
	require.NoError(t, err)
	withEvidence, err := client.GetPerpetualMonth(ctx, req("2024-01"))
	require.NoError(t, err)
	require.NotNil(t, withEvidence.Msg.GetFundingEvidence())
	require.Equal(t, "موتور بک‌تست مشتقات هنوز در دسترس نیست", withEvidence.Msg.GetReplayRestriction())

	spot, err := client.ListDatasets(ctx, connect.NewRequest(&labv1.ListDatasetsRequest{}))
	require.NoError(t, err)
	require.Empty(t, spot.Msg.GetDatasets())
}
