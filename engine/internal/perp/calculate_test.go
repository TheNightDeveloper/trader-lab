package perp

import (
	"math"
	"testing"

	"github.com/stretchr/testify/require"
	"pgregory.net/rapid"

	"tradinglab/engine/internal/money"
)

const unit int64 = 100_000_000

func TestGoldenCalculate(t *testing.T) {
	for _, tc := range []struct {
		name                string
		side                Side
		exit, funding, fees int64
		net, roi, ret       int64
	}{
		{"long pays funding", Long, 110, -unit, 21_000_000, 879_000_000, 175_800, 17_580},
		{"short receives funding", Short, 90, unit, 19_000_000, 1_081_000_000, 216_200, 21_620},
	} {
		t.Run(tc.name, func(t *testing.T) {
			r, err := Calculate(Scenario{
				Side: tc.side, Entry: 100 * unit, Exit: tc.exit * unit,
				Qty: unit, Account: 500 * unit, Leverage: 2, Fee: 1000, Funding: tc.funding,
			})
			require.NoError(t, err)
			require.Equal(t, Result{100 * unit, 50 * unit, 10 * unit, tc.fees, tc.net,
				money.Ratio(tc.roi), money.Ratio(tc.ret)}, r)
		})
	}
}

func TestPricePnLDoesNotDependOnLeverage(t *testing.T) {
	rapid.Check(t, func(t *rapid.T) {
		s := Scenario{
			Side:    rapid.SampledFrom([]Side{Long, Short}).Draw(t, "side"),
			Qty:     rapid.Int64Range(unit/1000, unit).Draw(t, "qty"),
			Entry:   rapid.Int64Range(unit, 1000*unit).Draw(t, "entry"),
			Exit:    rapid.Int64Range(unit, 1000*unit).Draw(t, "exit"),
			Account: 2000 * unit, Leverage: 1, Fee: 1000,
			Funding: rapid.Int64Range(-unit, unit).Draw(t, "funding"),
		}
		first, err := Calculate(s)
		require.NoError(t, err)
		s.Leverage = rapid.Int32Range(2, 100).Draw(t, "leverage")
		second, err := Calculate(s)
		require.NoError(t, err)
		require.Equal(t, first.Gross, second.Gross)
		require.Equal(t, first.Net, second.Net)
		require.Equal(t, first.AccountReturn, second.AccountReturn)
		require.Less(t, second.InitialMargin, first.InitialMargin)
		require.Equal(t, second.Gross-second.Fees+s.Funding, second.Net)
	})
}

func TestInvalidScenario(t *testing.T) {
	valid := Scenario{Side: Long, Entry: 100 * unit, Exit: 110 * unit, Qty: unit, Account: 50 * unit, Leverage: 2}
	s := valid
	s.Fee = 1000
	_, err := Calculate(s)
	require.ErrorIs(t, err, ErrInput)
	s = valid
	s.Side = 0
	_, err = Calculate(s)
	require.ErrorIs(t, err, ErrInput)
	s = valid
	s.Funding = math.MaxInt64
	_, err = Calculate(s)
	require.ErrorIs(t, err, money.ErrOverflow)
}
