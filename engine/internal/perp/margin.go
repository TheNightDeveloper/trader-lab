package perp

import (
	"crypto/sha256"
	"errors"
	"fmt"
	"slices"
	"time"

	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/money"
)

var ErrMarginNotional = errors.New("perpetual margin: notional outside the tier schedule")

// MarginTier's upper bound is inclusive. All USDT amounts use scale 8.
type MarginTier struct {
	NotionalCap int64
	MaxLeverage int32
	Rate        money.Ratio
	deduction   int64
}

// MarginSchedule represents a reviewed, bounded window for opening positions.
type MarginSchedule struct {
	instrument  string
	from, until time.Time
	revision    string
	sources     []string
	tiers       []MarginTier
}

func (s MarginSchedule) From() time.Time     { return s.from }
func (s MarginSchedule) Until() time.Time    { return s.until }
func (s MarginSchedule) Revision() string    { return s.revision }
func (s MarginSchedule) Sources() []string   { return slices.Clone(s.sources) }
func (s MarginSchedule) Tiers() []MarginTier { return slices.Clone(s.tiers) }

// Maintenance calculates the requirement for a nonnegative mark notional.
// Rounding upward to one minor unit keeps the requirement conservative.
func (s MarginSchedule) Maintenance(notional int64) (int64, error) {
	tier, err := s.tierFor(notional)
	if err != nil {
		return 0, err
	}
	gross, err := tier.Rate.Apply(notional, money.Ceil)
	if err != nil {
		return 0, err
	}
	return money.SubInt64(gross, tier.deduction)
}

func (s MarginSchedule) tierFor(notional int64) (MarginTier, error) {
	if notional < 0 {
		return MarginTier{}, ErrMarginNotional
	}
	for _, tier := range s.tiers {
		if notional <= tier.NotionalCap {
			return tier, nil
		}
	}
	return MarginTier{}, ErrMarginNotional
}

// HistoricalMarginSchedule requires coverage for the entire half-open interval.
func HistoricalMarginSchedule(instrument string, from, until time.Time) (MarginSchedule, bool) {
	s := btcusdtJanuary2024
	if instrument != s.instrument || !from.Before(until) || from.Before(s.from) || until.After(s.until) {
		return MarginSchedule{}, false
	}
	return s, true
}

const usdtUnits = 100_000_000

var btcusdtJanuary2024 = mustMarginSchedule(
	instrument.BinanceUSDMBTC,
	time.Date(2024, 1, 1, 0, 0, 0, 0, time.UTC),
	time.Date(2024, 2, 1, 0, 0, 0, 0, time.UTC),
	[]string{
		"https://www.binance.com/en/support/announcement/detail/d75c5ca94f704e96a6a4e55ffddfd65d",
		"https://www.binance.com/en/support/announcement/detail/aa735cd2d8bd4e7bb092179cf086e486",
	},
	[]MarginTier{
		{NotionalCap: 50_000 * usdtUnits, MaxLeverage: 125, Rate: 4_000},
		{NotionalCap: 500_000 * usdtUnits, MaxLeverage: 100, Rate: 5_000},
		{NotionalCap: 10_000_000 * usdtUnits, MaxLeverage: 50, Rate: 10_000},
		{NotionalCap: 80_000_000 * usdtUnits, MaxLeverage: 20, Rate: 25_000},
		{NotionalCap: 150_000_000 * usdtUnits, MaxLeverage: 10, Rate: 50_000},
		{NotionalCap: 300_000_000 * usdtUnits, MaxLeverage: 5, Rate: 100_000},
		{NotionalCap: 450_000_000 * usdtUnits, MaxLeverage: 4, Rate: 125_000},
		{NotionalCap: 600_000_000 * usdtUnits, MaxLeverage: 3, Rate: 150_000},
		{NotionalCap: 800_000_000 * usdtUnits, MaxLeverage: 2, Rate: 250_000},
		{NotionalCap: 1_000_000_000 * usdtUnits, MaxLeverage: 1, Rate: 500_000},
	},
)

// Invalid compiled schedules are build errors. The deduction makes the
// maintenance requirement continuous across bracket boundaries.
func mustMarginSchedule(instrument string, from, until time.Time, sources []string, tiers []MarginTier) MarginSchedule {
	manifest := fmt.Appendf(nil, "perpetual-margin/v1\n%s\n%s\n%s\n", instrument, from.Format(time.RFC3339), until.Format(time.RFC3339))
	for _, source := range sources {
		manifest = fmt.Appendf(manifest, "%s\n", source)
	}
	var prev MarginTier
	for i := range tiers {
		tier := &tiers[i]
		if tier.NotionalCap <= prev.NotionalCap || tier.NotionalCap%usdtUnits != 0 ||
			tier.Rate <= 0 || tier.Rate < prev.Rate || tier.Rate >= money.RatioOne ||
			tier.MaxLeverage < 1 || (i > 0 && tier.MaxLeverage > prev.MaxLeverage) {
			panic("invalid compiled perpetual margin tier")
		}
		offset, err := (tier.Rate - prev.Rate).Apply(prev.NotionalCap, money.Floor)
		if err != nil {
			panic(err)
		}
		tier.deduction, err = money.AddInt64(prev.deduction, offset)
		if err != nil {
			panic(err)
		}
		prev = *tier
		manifest = fmt.Appendf(manifest, "%d,%d,%d,%d\n", tier.NotionalCap, tier.MaxLeverage, tier.Rate, tier.deduction)
	}
	digest := sha256.Sum256(manifest)
	return MarginSchedule{
		instrument: instrument, from: from, until: until, revision: fmt.Sprintf("%x", digest),
		sources: sources, tiers: tiers,
	}
}
