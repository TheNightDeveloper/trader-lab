package data

import (
	"context"
	"fmt"
	"maps"
	"testing"
	"time"

	"github.com/stretchr/testify/require"
)

func TestLoadPerpetualMonth(t *testing.T) {
	const root = "/data/futures/um/monthly/"
	const markPath = root + "markPriceKlines/BTCUSDT/1m/BTCUSDT-1m-2024-01.zip"
	last := series(31 * 1440)
	mark := series(31 * 1440)
	mark[0].C.V = mark[0].L.V
	mark[0].Volume.V = 0
	funding := fmt.Sprintf("calc_time,funding_interval_hours,last_funding_rate\n%d,8,0.00010250\n%d,4,-0.00001\n",
		t0.UnixMilli(), t0.Add(4*time.Hour+time.Millisecond).UnixMilli())
	files := map[string][]byte{
		root + "klines/BTCUSDT/1m/BTCUSDT-1m-2024-01.zip": zipCSV(t, "last.csv", csvFor(last)),
		markPath: zipCSV(t, "mark.csv", csvFor(mark)),
		root + "fundingRate/BTCUSDT/BTCUSDT-fundingRate-2024-01.zip": zipCSV(t, "funding.csv", funding),
	}
	srv := archiveServer(t, files, false)
	result, err := LoadPerpetualMonth(context.Background(), srv.Client(), srv.URL, t0, delay)
	require.NoError(t, err)
	require.Equal(t, BinanceUSDMBTC, result.Last[0].Instrument)
	require.NotEqual(t, result.Last[0].C, result.Mark[0].C)
	require.Equal(t, t0.Add(time.Minute+delay), result.Mark[0].AvailableAt)
	require.Equal(t, []PerpetualFunding{
		{At: t0, IntervalHours: 8, Rate: 10250},
		{At: t0.Add(4*time.Hour + time.Millisecond), IntervalHours: 4, Rate: -1000},
	}, result.Funding)
	require.Len(t, result.FundingSHA, 64)
	require.NotEqual(t, result.LastSHA, result.MarkSHA)

	incompleteFiles := maps.Clone(files)
	incompleteFiles[markPath] = zipCSV(t, "incomplete.csv", csvFor(mark[1:]))
	incomplete := archiveServer(t, incompleteFiles, false)
	partial, err := LoadPerpetualMonth(context.Background(), incomplete.Client(), incomplete.URL, t0, delay)
	require.ErrorIs(t, err, ErrGap)
	require.Empty(t, partial.Last)
}

func TestPerpetualFundingRejectsDuplicateTimestamp(t *testing.T) {
	funding := fmt.Sprintf("calc_time,funding_interval_hours,last_funding_rate\n%d,8,0.0001\n%d,8,0.0001\n",
		t0.UnixMilli(), t0.UnixMilli())
	file := ArchiveFile{Zip: zipCSV(t, "duplicate.csv", funding)}
	parsed, err := parsePerpetualFunding(context.Background(), file, t0, t0.AddDate(0, 1, 0))
	require.ErrorContains(t, err, "invalid funding record at row 3")
	require.Empty(t, parsed)
}
