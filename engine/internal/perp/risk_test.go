package perp

import (
	"testing"

	"github.com/stretchr/testify/require"
)

func TestSizeForStopUsesLossAndBufferIndependently(t *testing.T) {
	for _, side := range []Side{Long, Short} {
		stop := (100 - int64(side)*10) * usdtUnits
		spec, schedule, _ := replayFixture(t, side, MarkStop, stop/usdtUnits, 1)
		scenario := spec.Position
		scenario.Entry, scenario.Fee = 100*usdtUnits, 0
		limits := RiskLimits{LossBudget: 20 * usdtUnits, LastFillAtStop: stop, MarkBuffer: 10_000}
		got, err := SizeForStop(scenario, scenario.Entry, stop, limits, schedule)
		require.NoError(t, err)
		require.EqualValues(t, 2*usdtUnits, got.Qty)
		require.EqualValues(t, limits.LossBudget, got.ModeledLoss)
		require.EqualValues(t, int64(100)-int64(side), got.BufferMark*100/stop)

		scenario.Fee = 1000
		fees, err := SizeForStop(scenario, scenario.Entry, stop, limits, schedule)
		require.NoError(t, err)
		require.Less(t, fees.Qty, got.Qty)
		scenario.Qty = fees.Qty + 1
		_, fits, err := sizeFits(scenario, fees.BufferMark, limits, schedule)
		require.NoError(t, err)
		require.False(t, fits)

		scenario.Leverage = 10
		_, err = SizeForStop(scenario, scenario.Entry, stop, limits, schedule)
		require.ErrorIs(t, err, ErrInput, "buffer near liquidation prevents all sizes")
	}
}

func TestSizeForStopRespectsTierLeverage(t *testing.T) {
	spec, schedule, _ := replayFixture(t, Long, MarkStop, 9990, 1)
	s := spec.Position
	s.Entry, s.Account, s.Leverage, s.Fee = 10_000*usdtUnits, 10_000*usdtUnits, 125, 0
	limits := RiskLimits{LossBudget: 500 * usdtUnits, LastFillAtStop: 9990 * usdtUnits, MarkBuffer: 1000}
	r, err := SizeForStop(s, s.Entry, spec.Stop, limits, schedule)
	require.NoError(t, err)
	require.EqualValues(t, 5*usdtUnits, r.Qty, "tier cap is inclusive")
	s.Qty = r.Qty
	p, err := OpenIsolatedPosition(s, schedule)
	require.NoError(t, err)
	at, err := p.AssessMark(r.BufferMark)
	require.NoError(t, err)
	require.False(t, at.Triggered)
	s.Qty++
	_, err = OpenIsolatedPosition(s, schedule)
	require.ErrorIs(t, err, ErrTierLeverage)
}
