package perp

import (
	"testing"
	"time"

	"github.com/stretchr/testify/require"

	"tradinglab/engine/internal/instrument"
)

func TestHistoricalMarginScheduleRequiresFullCoverage(t *testing.T) {
	from := time.Date(2024, 1, 1, 0, 0, 0, 0, time.UTC)
	to := from.AddDate(0, 1, 0)
	s, ok := HistoricalMarginSchedule(instrument.BinanceUSDMBTC, from, to)
	require.True(t, ok)
	require.Len(t, s.Revision(), 64)
	require.Len(t, s.Tiers(), 10)
	require.Len(t, s.Sources(), 2)
	require.Equal(t, from, s.From())
	require.Equal(t, to, s.Until())
	for _, window := range [][2]time.Time{
		{from.Add(-time.Nanosecond), to}, {from, to.Add(time.Nanosecond)}, {to, to.Add(time.Hour)}, {to, to},
	} {
		_, ok := HistoricalMarginSchedule(instrument.BinanceUSDMBTC, window[0], window[1])
		require.False(t, ok)
	}
	_, ok = HistoricalMarginSchedule("BTCUSDT", from, to)
	require.False(t, ok)

	s.Tiers()[0].NotionalCap = 0
	s.Sources()[0] = ""
	reloaded, ok := HistoricalMarginSchedule(instrument.BinanceUSDMBTC, from.Add(time.Hour), to)
	require.True(t, ok)
	require.Equal(t, s.Revision(), reloaded.Revision())
	require.EqualValues(t, 50_000*usdtUnits, reloaded.Tiers()[0].NotionalCap)
	require.NotEmpty(t, reloaded.Sources()[0])
}

func TestMaintenanceMarginMatchesBracketBoundaries(t *testing.T) {
	s := btcusdtJanuary2024
	cases := []struct{ notional, margin int64 }{
		{0, 0},
		{1, 1},
		{50_000 * usdtUnits, 200 * usdtUnits},
		{50_000*usdtUnits + 1, 200*usdtUnits + 1},
		{100_000 * usdtUnits, 450 * usdtUnits},
		{500_000 * usdtUnits, 2_450 * usdtUnits},
		{500_000*usdtUnits + 1, 2_450*usdtUnits + 1},
		{10_000_000 * usdtUnits, 97_450 * usdtUnits},
		{1_000_000_000 * usdtUnits, 211_597_450 * usdtUnits},
	}
	for _, tc := range cases {
		got, err := s.Maintenance(tc.notional)
		require.NoError(t, err, "notional units %d", tc.notional)
		require.Equal(t, tc.margin, got, "notional units %d", tc.notional)
	}
	for _, invalid := range []int64{-1, 1_000_000_000*usdtUnits + 1} {
		_, err := s.Maintenance(invalid)
		require.ErrorIs(t, err, ErrMarginNotional)
	}
}
