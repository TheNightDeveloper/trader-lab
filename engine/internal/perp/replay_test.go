package perp

import (
	"testing"
	"time"

	"github.com/stretchr/testify/require"

	"tradinglab/engine/internal/instrument"
)

func replayFixture(t *testing.T, side Side, basis StopBasis, stop int64, length int) (ReplaySpec, MarginSchedule, []ReplayMinute) {
	t.Helper()
	from := time.Date(2024, 1, 1, 7, 59, 0, 0, time.UTC)
	until := from.Add(time.Duration(length) * time.Minute)
	schedule, ok := HistoricalMarginSchedule(instrument.BinanceUSDMBTC, from, until)
	require.True(t, ok)
	spec := ReplaySpec{
		Position: Scenario{Side: side, Qty: usdtUnits, Leverage: 2, Account: 1000 * usdtUnits, Fee: 1000},
		From:     from, Until: until, Stop: stop * usdtUnits, Basis: basis,
	}
	bars := make([]ReplayMinute, length)
	for i := range bars {
		at := from.Add(time.Duration(i) * time.Minute)
		bars[i] = ReplayMinute{At: at, LastOpen: 100 * usdtUnits, LastHigh: 100 * usdtUnits, LastLow: 100 * usdtUnits,
			LastClose: 100 * usdtUnits, MarkOpen: 100 * usdtUnits, MarkHigh: 100 * usdtUnits, MarkLow: 100 * usdtUnits}
	}
	return spec, schedule, bars
}

func TestReplayFundingAfterPartialReduction(t *testing.T) {
	for _, side := range []Side{Long, Short} {
		stop := int64(80)
		if side == Short {
			stop = 120
		}
		spec, schedule, bars := replayFixture(t, side, MarkStop, stop, 3)
		spec.ReduceAt = bars[1].At
		spec.ReduceQty = usdtUnits / 4
		bars[1].LastOpen, bars[1].LastHigh = 104*usdtUnits, 104*usdtUnits
		bars[2].LastLow, bars[2].LastClose = 96*usdtUnits, 96*usdtUnits
		paidAt := bars[1].At.Add(time.Millisecond)
		// Funding uses the verified 92 Mark, although the bar's theoretical
		// Last fill and its Mark candle are both at other prices.
		r, err := Replay(spec, schedule, bars, []Settlement{{paidAt, 92 * usdtUnits, 1_000_000}})
		require.NoError(t, err)
		require.Len(t, r.Events, 4)
		require.Equal(t, "reduction", r.Events[1].Kind)
		require.Equal(t, "funding", r.Events[2].Kind)
		require.True(t, paidAt.Equal(r.Events[2].At))
		require.EqualValues(t, 3*usdtUnits/4, r.Events[2].Qty)
		require.Equal(t, -int64(side)*69*usdtUnits/100, r.Funding)
		require.Equal(t, -int64(side)*2*usdtUnits, r.Gross)
		require.EqualValues(t, 198*usdtUnits/1000, r.Fees)
		require.Equal(t, "horizon", r.Events[3].Kind)
		require.Equal(t, spec.Position.Account+r.Gross+r.Funding-r.Fees+r.Deficit, r.FinalBalance)
	}
}

func TestReplayStopBasisAndLiquidationPriority(t *testing.T) {
	spec, schedule, bars := replayFixture(t, Long, MarkStop, 90, 2)
	bars[1].LastLow, bars[1].MarkLow = 95*usdtUnits, 88*usdtUnits
	mark, err := Replay(spec, schedule, bars, nil)
	require.NoError(t, err)
	require.Equal(t, "stop", mark.Events[1].Kind)
	require.EqualValues(t, 95*usdtUnits, mark.Events[1].Price, "Mark triggers, Last fills")
	spec.Basis = LastStop
	last, err := Replay(spec, schedule, bars, nil)
	require.NoError(t, err)
	require.Equal(t, "horizon", last.Events[1].Kind)

	bars[1].LastLow, bars[1].MarkLow = 40*usdtUnits, 48*usdtUnits
	liquidated, err := Replay(spec, schedule, bars, nil)
	require.NoError(t, err)
	require.Equal(t, "liquidation", liquidated.Events[1].Kind)
	require.True(t, liquidated.Events[1].StopAlsoTouched)
	require.EqualValues(t, 40*usdtUnits, liquidated.Events[1].Price)
	require.EqualValues(t, 1004*usdtUnits/100, liquidated.Deficit)
	require.Equal(t, spec.Position.Account-liquidated.InitialMargin-liquidated.Events[0].Fee, liquidated.FinalBalance)

	// At a Mark gap, execute on Last open even if Last has not hit the stop.
	bars[1].MarkOpen, bars[1].LastOpen = 48*usdtUnits, 97*usdtUnits
	gap, err := Replay(spec, schedule, bars, nil)
	require.NoError(t, err)
	require.Equal(t, "liquidation", gap.Events[1].Kind)
	require.EqualValues(t, 97*usdtUnits, gap.Events[1].Price)
	require.False(t, gap.Events[1].StopAlsoTouched)
}

func TestReplayConservationAndCoverage(t *testing.T) {
	for _, side := range []Side{Long, Short} {
		stop := int64(70)
		if side == Short {
			stop = 130
		}
		spec, schedule, bars := replayFixture(t, side, MarkStop, stop, 3)
		bars[2].LastLow, bars[2].LastClose = 93*usdtUnits, 93*usdtUnits
		for q := int64(2); q < 62; q++ {
			spec.Position.Qty = q*usdtUnits/19 + 1
			spec.ReduceAt, spec.ReduceQty = bars[1].At, spec.Position.Qty/3
			f := []Settlement{{bars[1].At.Add(time.Millisecond), 99*usdtUnits + 3, q - 32}}
			r1, err := Replay(spec, schedule, bars, f)
			require.NoError(t, err)
			spec.Position.Leverage = 3
			r2, err := Replay(spec, schedule, bars, f)
			require.NoError(t, err)
			spec.Position.Leverage = 2
			require.Equal(t, r1.Gross, r2.Gross)
			require.Equal(t, r1.FinalBalance, r2.FinalBalance)
			require.NotEqual(t, r1.InitialMargin, r2.InitialMargin)
			require.GreaterOrEqual(t, r1.FinalBalance, int64(0))
			require.Equal(t, spec.Position.Account+r1.Gross+r1.Funding-r1.Fees+r1.Deficit, r1.FinalBalance)
		}
		_, err := Replay(spec, schedule, bars[:2], nil)
		require.ErrorIs(t, err, ErrReplayCoverage)
		bars[1].At = bars[2].At
		_, err = Replay(spec, schedule, bars, nil)
		require.ErrorIs(t, err, ErrReplayCoverage)
	}
}

func TestReplayFundingCanTriggerLiquidation(t *testing.T) {
	spec, schedule, bars := replayFixture(t, Short, LastStop, 160, 2)
	spec.Position.Fee = 0
	spec.Position.Leverage = 5
	f := Settlement{bars[1].At.Add(time.Millisecond), 119 * usdtUnits, -500_000}
	r, err := Replay(spec, schedule, bars, []Settlement{f})
	require.NoError(t, err)
	require.Len(t, r.Events, 3)
	require.Equal(t, "funding", r.Events[1].Kind)
	require.Equal(t, "liquidation", r.Events[2].Kind)
	require.Equal(t, r.Events[1].At, r.Events[2].At)
	require.EqualValues(t, -595*usdtUnits/1000, r.Funding)
}

func TestReplayReductionCannotReversePosition(t *testing.T) {
	spec, schedule, bars := replayFixture(t, Short, LastStop, 110, 3)
	spec.ReduceAt = bars[1].At
	spec.ReduceQty = spec.Position.Qty + 1
	_, err := Replay(spec, schedule, bars, nil)
	require.ErrorIs(t, err, ErrInput)
}
