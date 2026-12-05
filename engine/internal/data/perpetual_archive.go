package data

import (
	"context"
	"encoding/csv"
	"errors"
	"fmt"
	"io"
	"net/http"
	"strconv"
	"time"

	"tradinglab/engine/internal/instrument"
	"tradinglab/engine/internal/money"
)

// BinanceUSDMBTC identifies the first perpetual series independently of spot BTCUSDT.
const BinanceUSDMBTC = instrument.BinanceUSDMBTC

type PerpetualFunding struct {
	At            time.Time
	IntervalHours int
	Rate          int64 // fraction at scale 8
}

type PerpetualMonth struct {
	Instrument                   string
	From, To                     time.Time
	Last, Mark                   []Bar
	Funding                      []PerpetualFunding
	LastSHA, MarkSHA, FundingSHA string
}

var ErrFundingCoverage = errors.New("perpetual archive: funding schedule cannot be verified")

// LoadPerpetualMonth fetches verified USD-M archives for one UTC month.
// The funding archive publishes scheduled rates. Exact settlement marks and
// historical maintenance tiers need independent evidence before replay.
func LoadPerpetualMonth(ctx context.Context, client *http.Client, archiveBase string, month time.Time, delay time.Duration) (PerpetualMonth, error) {
	if delay < 0 {
		return PerpetualMonth{}, errors.New("perpetual archive: negative availability delay")
	}
	year, mon, _ := month.UTC().Date()
	from := time.Date(year, mon, 1, 0, 0, 0, 0, time.UTC)
	to := from.AddDate(0, 1, 0)
	base := archiveBase + "/data/futures/um/monthly/"
	suffix := from.Format("2006-01") + ".zip"
	result := PerpetualMonth{Instrument: BinanceUSDMBTC, From: from, To: to}
	for _, target := range []struct {
		series string
		bars   *[]Bar
		digest *string
	}{
		{"klines", &result.Last, &result.LastSHA},
		{"markPriceKlines", &result.Mark, &result.MarkSHA},
	} {
		file, err := FetchArchive(ctx, client, base+target.series+"/BTCUSDT/1m/BTCUSDT-1m-"+suffix)
		if err != nil {
			return PerpetualMonth{}, err
		}
		bars, err := ParseArchiveContext(ctx, file, result.Instrument, delay)
		if err != nil {
			return PerpetualMonth{}, fmt.Errorf("%s: %w", target.series, err)
		}
		count := int(to.Sub(from) / time.Minute)
		if len(bars) != count {
			return PerpetualMonth{}, fmt.Errorf("%s: %w: got %d rows, expected %d", target.series, ErrGap, len(bars), count)
		}
		for i, b := range bars {
			if !b.OpenTime.Equal(from.Add(time.Duration(i) * time.Minute)) {
				return PerpetualMonth{}, fmt.Errorf("%s: %w: out-of-sequence minute at row %d", target.series, ErrGap, i+1)
			}
			if why := badPrice(b); why != "" {
				return PerpetualMonth{}, fmt.Errorf("%s: row %d: %s", target.series, i+1, why)
			}
		}
		*target.bars, *target.digest = bars, file.SHA256
	}
	file, err := FetchArchive(ctx, client, base+"fundingRate/BTCUSDT/BTCUSDT-fundingRate-"+suffix)
	if err != nil {
		return PerpetualMonth{}, err
	}
	result.Funding, err = parsePerpetualFunding(ctx, file, from, to)
	if err != nil {
		return PerpetualMonth{}, fmt.Errorf("funding archive: %w", err)
	}
	result.FundingSHA = file.SHA256
	return result, nil
}

func parsePerpetualFunding(ctx context.Context, file ArchiveFile, from, to time.Time) ([]PerpetualFunding, error) {
	const maxFundingBytes = 1 << 20
	const maxFundingRows = 31 * 24
	stream, err := openArchiveCSV(file)
	if err != nil {
		return nil, err
	}
	defer func() { _ = stream.Close() }()
	limited := &io.LimitedReader{R: archiveReader{ctx, stream}, N: maxFundingBytes + 1}
	csv := csv.NewReader(limited)
	csv.FieldsPerRecord = 3
	row, err := csv.Read()
	if err != nil {
		return nil, err
	}
	if row[0] != "calc_time" || row[1] != "funding_interval_hours" || row[2] != "last_funding_rate" {
		return nil, errors.New("unexpected funding columns")
	}
	var result []PerpetualFunding
	var lastSlot time.Time
	for {
		row, err := csv.Read()
		if limited.N == 0 {
			return nil, fmt.Errorf("%w: funding CSV exceeds %d bytes", ErrLimit, maxFundingBytes)
		}
		if errors.Is(err, io.EOF) {
			break
		}
		if err != nil {
			return nil, err
		}
		if len(result) == maxFundingRows {
			return nil, fmt.Errorf("%w: too many funding rows", ErrLimit)
		}
		ms, timeErr := strconv.ParseInt(row[0], 10, 64)
		hours, hourErr := strconv.Atoi(row[1])
		rate, rateErr := money.Parse(row[2], 8)
		at := time.UnixMilli(ms).UTC()
		slot := at.Round(time.Hour)
		if timeErr != nil || slot.Before(from) || !slot.Before(to) ||
			hourErr != nil || hours < 1 || hours > 24 ||
			rateErr != nil || rate <= -100_000_000 || rate >= 100_000_000 ||
			(len(result) > 0 && !at.After(result[len(result)-1].At)) {
			return nil, fmt.Errorf("invalid funding record at row %d", len(result)+2)
		}
		// Binance USDⓈ-M uses UTC slots at 1h, 4h or 8h intervals.
		// Keep the raw archive timestamp and normalize only for coverage checks.
		if (hours != 1 && hours != 4 && hours != 8) || slot.Hour()%hours != 0 ||
			at.Sub(slot).Abs() > fundingSlotJitter || (!lastSlot.IsZero() && !slot.After(lastSlot)) {
			return nil, fmt.Errorf("%w: unexpected slot or interval at %s", ErrFundingCoverage, at)
		}
		expected := from
		if !lastSlot.IsZero() {
			expected = nextFundingSlot(lastSlot, hours)
		}
		if !slot.Equal(expected) {
			return nil, fmt.Errorf("%w: expected funding at %s, got %s", ErrGap, expected, slot)
		}
		result = append(result, PerpetualFunding{At: at, IntervalHours: hours, Rate: rate})
		lastSlot = slot
	}
	if len(result) == 0 {
		return nil, fmt.Errorf("%w: funding archive contains no records", ErrGap)
	}
	if next := nextFundingSlot(lastSlot, result[len(result)-1].IntervalHours); next.Before(to) {
		return nil, fmt.Errorf("%w: expected funding at %s before month end", ErrGap, next)
	}
	return result, nil
}

func nextFundingSlot(after time.Time, intervalHours int) time.Time {
	interval := time.Duration(intervalHours) * time.Hour
	return after.Truncate(interval).Add(interval)
}
