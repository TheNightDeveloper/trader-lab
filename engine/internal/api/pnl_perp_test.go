package api

import (
	"context"
	"errors"
	"testing"

	"connectrpc.com/connect"
	"github.com/stretchr/testify/require"

	labv1 "tradinglab/engine/internal/gen/lab/v1"
)

func TestCalculatePerpetualContract(t *testing.T) {
	h := &Pnl{}
	ctx := context.Background()
	req := &labv1.CalculatePerpetualRequest{
		Side: labv1.PerpetualSide_PERPETUAL_SIDE_SHORT, Leverage: 2,
		Entry: usdtP(10_000_000_000), Exit: usdtP(9_000_000_000),
		Qty: decP(1, 0), AccountEquity: usdtP(50_000_000_000),
		Fee: decP(1, 3), Funding: usdtP(100_000_000),
	}
	res, err := h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, "1081000000", res.Msg.GetNet().GetUnits())
	require.Equal(t, "216200", res.Msg.GetMarginRoi().GetUnits())
	require.Equal(t, "21620", res.Msg.GetAccountReturn().GetUnits())

	req.Qty = decP(1, 9)
	_, err = h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeInvalidArgument, connect.CodeOf(err))
	var status *connect.Error
	require.True(t, errors.As(err, &status))
	require.Contains(t, status.Message(), "qty")

	req.Qty = decP(1, 0)
	req.Fee, req.Funding = nil, nil
	omitted, err := h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, "1000000000", omitted.Msg.GetNet().GetUnits())
	req.Fee, req.Funding = decP(0, 6), usdtP(0)
	zero, err := h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, omitted.Msg.GetNet().GetUnits(), zero.Msg.GetNet().GetUnits())

	req.Fee = &labv1.Decimal{}
	_, err = h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeInvalidArgument, connect.CodeOf(err))
	require.ErrorContains(t, err, "fee")

	req.Fee, req.Funding = nil, &labv1.Money{Asset: "USDT"}
	_, err = h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeInvalidArgument, connect.CodeOf(err))
	require.ErrorContains(t, err, "funding")

	req.Funding = usdtP(-100_000_000)
	debit, err := h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, "900000000", debit.Msg.GetNet().GetUnits())
}

func TestCalculatePerpetualMarkAssessment(t *testing.T) {
	h := &Pnl{}
	ctx := t.Context()
	req := &labv1.CalculatePerpetualRequest{
		Side: labv1.PerpetualSide_PERPETUAL_SIDE_LONG, Leverage: 2,
		Entry: usdtP(100 * paperTestUnit), Exit: usdtP(110 * paperTestUnit),
		Qty: decP(1, 0), AccountEquity: usdtP(500 * paperTestUnit),
		Funding: usdtP(paperTestUnit),
		MarkScenario: &labv1.PerpetualMarkScenario{
			OpenedOnUtc: "2024-01-31", Mark: usdtP(50 * paperTestUnit), IsolatedFunding: usdtP(-paperTestUnit),
		},
	}
	res, err := h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, "1100000000", res.Msg.GetNet().GetUnits())
	at := res.Msg.GetMarkAssessment()
	require.Len(t, at.GetScheduleRevision(), 64)
	require.NotEmpty(t, at.GetPolicy())
	require.Equal(t, "4900000000", at.GetCollateral().GetUnits())
	require.Equal(t, "-100000000", at.GetEquityAtMark().GetUnits())
	require.Equal(t, "20000000", at.GetMaintenanceMargin().GetUnits())
	require.True(t, at.GetTriggered())
	require.NotNil(t, at.GetTriggerMark())

	req.MarkScenario.OpenedOnUtc = "2024-02-01"
	res, err = h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.Equal(t, "1100000000", res.Msg.GetNet().GetUnits())
	require.NotEmpty(t, res.Msg.GetMarkAssessment().GetUnavailableReason())
	require.Nil(t, res.Msg.GetMarkAssessment().GetEquityAtMark())

	req.MarkScenario.OpenedOnUtc = "2024-02-30"
	_, err = h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeInvalidArgument, connect.CodeOf(err))

	req.MarkScenario.OpenedOnUtc = "2024-01-01"
	req.MarkScenario.IsolatedFunding = &labv1.Money{}
	_, err = h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.Equal(t, connect.CodeInvalidArgument, connect.CodeOf(err))

	req.MarkScenario.IsolatedFunding = nil
	req.Leverage = 126
	res, err = h.CalculatePerpetual(ctx, connect.NewRequest(req))
	require.NoError(t, err)
	require.NotEmpty(t, res.Msg.GetMarkAssessment().GetUnavailableReason())
	require.Nil(t, res.Msg.GetMarkAssessment().GetTriggerMark())
}
