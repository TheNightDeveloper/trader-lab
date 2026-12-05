package perp

import (
	"testing"

	"github.com/stretchr/testify/require"
	"pgregory.net/rapid"

	"tradinglab/engine/internal/money"
)

func TestIsolatedMarksCrossAtAdversePrice(t *testing.T) {
	for _, tc := range []struct {
		name                 string
		side                 Side
		entry, trigger, safe int64
	}{
		{"long", Long, 100 * usdtUnits, 5_020_080_321, 5_020_080_322},
		{"short", Short, 100 * usdtUnits, 14_940_239_044, 14_940_239_043},
		{"short moves into next tier", Short, 40_000 * usdtUnits, 5_975_124_378_110, 5_975_124_378_109},
	} {
		t.Run(tc.name, func(t *testing.T) {
			p, err := OpenIsolatedPosition(Scenario{
				Side: tc.side, Entry: tc.entry, Qty: usdtUnits, Leverage: 2, Account: tc.entry,
			}, btcusdtJanuary2024)
			require.NoError(t, err)
			crossing, err := p.AssessMark(tc.trigger)
			require.NoError(t, err)
			require.Equal(t, tc.trigger, crossing.TriggerMark)
			require.True(t, crossing.Triggered)
			safe, err := p.AssessMark(tc.safe)
			require.NoError(t, err)
			require.False(t, safe.Triggered)
		})
	}
}

func TestIsolatedFundingAndTierLimits(t *testing.T) {
	s := Scenario{Side: Long, Entry: 100 * usdtUnits, Qty: usdtUnits, Leverage: 2, Account: 500 * usdtUnits}
	p, err := OpenIsolatedPosition(s, btcusdtJanuary2024)
	require.NoError(t, err)
	before, err := p.AssessMark(s.Entry)
	require.NoError(t, err)
	exact, err := p.WithFunding(before.Maintenance - before.Collateral)
	require.NoError(t, err)
	at, err := exact.AssessMark(s.Entry)
	require.NoError(t, err)
	require.Equal(t, at.Maintenance, at.Equity)
	require.Equal(t, s.Entry, at.TriggerMark)
	require.True(t, at.Triggered, "the boundary triggers at equality")
	credit, err := exact.WithFunding(1)
	require.NoError(t, err)
	after, err := credit.AssessMark(s.Entry)
	require.NoError(t, err)
	require.False(t, after.Triggered)
	require.Less(t, after.TriggerMark, at.TriggerMark)
	require.Equal(t, p.FreeAfterOpen(), credit.FreeAfterOpen())
	require.Equal(t, before.Collateral, p.collateral)

	s.Leverage = 1
	full, err := OpenIsolatedPosition(s, btcusdtJanuary2024)
	require.NoError(t, err)
	at, err = full.AssessMark(s.Entry)
	require.NoError(t, err)
	require.Zero(t, at.TriggerMark)

	s.Entry = 50_001 * usdtUnits
	s.Account = s.Entry
	s.Leverage = 101
	_, err = OpenIsolatedPosition(s, btcusdtJanuary2024)
	require.ErrorIs(t, err, ErrTierLeverage)
	s.Leverage = 100
	atTier, err := OpenIsolatedPosition(s, btcusdtJanuary2024)
	require.NoError(t, err)
	_, err = atTier.AssessMark(1_000_000_001 * usdtUnits)
	require.ErrorIs(t, err, ErrMarginNotional)
}

func TestIsolatedOpeningAndFundingConserveCash(t *testing.T) {
	rapid.Check(t, func(t *rapid.T) {
		s := Scenario{
			Side: Long, Entry: rapid.Int64Range(1, 50_000).Draw(t, "entry") * usdtUnits,
			Qty:      rapid.Int64Range(1, usdtUnits).Draw(t, "qty"),
			Leverage: rapid.Int32Range(1, 125).Draw(t, "leverage"),
			Account:  100_000 * usdtUnits, Fee: 1_000,
		}
		funding := rapid.Int64Range(-100*usdtUnits, 100*usdtUnits).Draw(t, "funding")
		p, err := OpenIsolatedPosition(s, btcusdtJanuary2024)
		require.NoError(t, err)
		r, err := Calculate(Scenario{Side: s.Side, Entry: s.Entry, Exit: s.Entry, Qty: s.Qty, Leverage: s.Leverage, Account: s.Account, Fee: s.Fee})
		require.NoError(t, err)
		entryFee, err := s.Fee.Apply(r.Notional, money.Ceil)
		require.NoError(t, err)
		funded, err := p.WithFunding(funding)
		require.NoError(t, err)
		require.Equal(t, s.Account+funding, funded.collateral+funded.FreeAfterOpen()+entryFee)
	})
}
