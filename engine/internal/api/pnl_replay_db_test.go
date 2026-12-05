package api

import (
	"net/http"
	"strings"
	"testing"
	"time"

	"connectrpc.com/connect"
	"github.com/stretchr/testify/require"

	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/gen/lab/v1/labv1connect"
	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/perp"
	"tradinglab/engine/internal/report"
	"tradinglab/engine/internal/store/db"
	"tradinglab/engine/internal/store/storetest"
)

func TestReplayPerpetualArchiveContract(t *testing.T) {
	st := storetest.Open(t)
	ctx := t.Context()
	handler := &Pnl{Svc: report.Service{Store: st}}
	srv := serve(t, func(mux *http.ServeMux) { mux.Handle(labv1connect.NewPnlServiceHandler(handler)) })
	client := labv1connect.NewPnlServiceClient(srv.Client(), srv.URL)
	date := time.Date(2024, 1, 1, 0, 0, 0, 0, time.UTC)
	month := db.InsertPerpetualMonthParams{
		ID: strings.Repeat("a", 64), Instrument: instrument.BinanceUSDMBTC, RangeFrom: date,
		RangeTo: date.AddDate(0, 1, 0), MinuteCount: 31 * 1440, FundingCount: 93,
	}
	_, err := st.InsertPerpetualMonth(ctx, month)
	require.NoError(t, err)
	other := month
	other.ID = strings.Repeat("b", 64)
	_, err = st.InsertPerpetualMonth(ctx, other)
	require.NoError(t, err)
	unrelatedID, evidenceID := strings.Repeat("c", 64), strings.Repeat("d", 64)
	_, err = st.InsertPerpetualFundingEvidence(ctx, db.InsertPerpetualFundingEvidenceParams{
		ID: unrelatedID, MonthID: other.ID, SettlementCount: month.FundingCount,
	})
	require.NoError(t, err)

	const unit int64 = 100_000_000
	at := date.Add(7*time.Hour + 59*time.Minute)
	req := &labv1.ReplayPerpetualRequest{
		ArchiveId: month.ID, FundingEvidenceId: evidenceID,
		FromUnixMs: at.UnixMilli(), UntilUnixMs: at.Add(2 * time.Minute).UnixMilli(),
		Side: labv1.PerpetualSide_PERPETUAL_SIDE_LONG, Qty: decP(unit, 8), AccountEquity: usdtP(1000 * unit),
		Leverage: 2, Stop: usdtP(95 * unit), StopBasis: labv1.PerpetualStopBasis_PERPETUAL_STOP_BASIS_LAST,
	}
	_, err = client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeFailedPrecondition, code(err))
	req.FundingEvidenceId = unrelatedID
	_, err = client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeFailedPrecondition, code(err))
	req.FundingEvidenceId = evidenceID

	_, err = st.InsertPerpetualFundingEvidence(ctx, db.InsertPerpetualFundingEvidenceParams{
		ID: evidenceID, MonthID: month.ID, SettlementCount: month.FundingCount,
	})
	require.NoError(t, err)
	var rates []db.CopyPerpetualFundingRatesParams
	var funding []db.CopyPerpetualFundingSettlementsParams
	for slot := date; slot.Before(month.RangeTo); slot = slot.Add(8 * time.Hour) {
		rates = append(rates, db.CopyPerpetualFundingRatesParams{MonthID: month.ID, ReportedAt: slot, IntervalHours: 8, Rate: 1_000_000})
		funding = append(funding, db.CopyPerpetualFundingSettlementsParams{
			EvidenceID: evidenceID, SettledAt: slot.Add(time.Millisecond), Rate: 1_000_000, Mark: 90 * unit,
		})
	}
	_, err = st.CopyPerpetualFundingRates(ctx, rates)
	require.NoError(t, err)
	_, err = st.CopyPerpetualFundingSettlements(ctx, funding[1:])
	require.NoError(t, err)
	_, err = client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeFailedPrecondition, code(err), "a missing settlement outside the replay interval still makes evidence incomplete")
	_, err = st.CopyPerpetualFundingSettlements(ctx, funding[:1])
	require.NoError(t, err)
	_, err = client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeFailedPrecondition, code(err), "a missing minute blocks a replay")
	for i := 0; i < 2; i++ {
		minute := at.Add(time.Duration(i) * time.Minute)
		_, err = st.CopyPerpetualMinutes(ctx, []db.CopyPerpetualMinutesParams{{
			MonthID: month.ID, OpenTime: minute, AvailableAt: minute.Add(time.Minute),
			LastO: 100 * unit, LastH: 101 * unit, LastL: 98 * unit, LastC: 99 * unit,
			MarkO: 100 * unit, MarkH: 100 * unit, MarkL: 90 * unit, MarkC: 98 * unit,
		}})
		require.NoError(t, err)
	}
	res, err := client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, month.ID, res.Msg.GetArchiveId())
	require.Equal(t, evidenceID, res.Msg.GetFundingEvidenceId())
	require.Len(t, res.Msg.GetScheduleRevision(), 64)
	require.Equal(t, perp.ReplayPolicy, res.Msg.GetPolicy())
	require.Equal(t, "99810000000", res.Msg.GetFinalBalance().GetUnits())
	require.Len(t, res.Msg.GetEvents(), 3)
	got := res.Msg.GetEvents()[1]
	require.Equal(t, "funding", got.GetKind())
	require.Equal(t, funding[1].SettledAt.UnixMilli(), got.GetAtUnixMs())
	require.Equal(t, "9000000000", got.GetPrice().GetUnits())

	req.RiskLimits = &labv1.PerpetualRiskLimits{
		LossBudget: usdtP(10 * unit), LastFillAtStop: usdtP(95 * unit), MarkBuffer: ratioP(10_000),
	}
	_, err = client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeInvalidArgument, code(err), "cannot combine a manual quantity with sizing")
	req.Qty = nil
	_, err = client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeInvalidArgument, code(err), "a Last stop does not establish a Mark buffer")
	req.StopBasis = labv1.PerpetualStopBasis_PERPETUAL_STOP_BASIS_MARK
	sized, err := client.ReplayPerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, "200000000", sized.Msg.GetRiskSize().GetQty().GetUnits())
	require.Equal(t, "1000000000", sized.Msg.GetRiskSize().GetModeledLoss().GetUnits())
	require.Equal(t, "9405000000", sized.Msg.GetRiskSize().GetBufferMark().GetUnits())
	require.Equal(t, "200000000", sized.Msg.GetEvents()[0].GetQty().GetUnits())
}
