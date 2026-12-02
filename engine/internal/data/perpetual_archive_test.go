package data

import (
	"context"
	"fmt"
	"maps"
	"slices"
	"strings"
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
	rows := fundingMonthRows()
	funding := fundingCSV(rows)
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
	require.Len(t, result.Funding, len(rows))
	require.Equal(t, []PerpetualFunding{
		{At: t0, IntervalHours: 8, Rate: 10250},
		{At: t0.Add(4*time.Hour + time.Millisecond), IntervalHours: 4, Rate: -1000},
	}, result.Funding[:2])
	require.Len(t, result.FundingSHA, 64)
	require.NotEqual(t, result.LastSHA, result.MarkSHA)

	incompleteFiles := maps.Clone(files)
	incompleteFiles[markPath] = zipCSV(t, "incomplete.csv", csvFor(mark[1:]))
	incomplete := archiveServer(t, incompleteFiles, false)
	partial, err := LoadPerpetualMonth(context.Background(), incomplete.Client(), incomplete.URL, t0, delay)
	require.ErrorIs(t, err, ErrGap)
	require.Empty(t, partial.Last)
}

func fundingMonthRows() []string {
	rows := []string{fmt.Sprintf("%d,8,0.00010250", t0.UnixMilli())}
	for at := t0.Add(4 * time.Hour); at.Before(t0.AddDate(0, 1, 0)); at = at.Add(4 * time.Hour) {
		rows = append(rows, fmt.Sprintf("%d,4,-0.00001", at.Add(time.Millisecond).UnixMilli()))
	}
	return rows
}

func fundingCSV(rows []string) string {
	return "calc_time,funding_interval_hours,last_funding_rate\n" + strings.Join(rows, "\n") + "\n"
}

func TestPerpetualFundingCoverage(t *testing.T) {
	rows := fundingMonthRows()
	for name, index := range map[string]int{"first": 0, "middle": 20, "last": len(rows) - 1} {
		t.Run(name, func(t *testing.T) {
			partial := slices.Delete(slices.Clone(rows), index, index+1)
			file := ArchiveFile{Zip: zipCSV(t, "partial.csv", fundingCSV(partial))}
			out, err := parsePerpetualFunding(t.Context(), file, t0, t0.AddDate(0, 1, 0))
			require.ErrorIs(t, err, ErrGap)
			require.Empty(t, out)
		})
	}
	rows[1] = fmt.Sprintf("%d,2,-0.00001", t0.Add(4*time.Hour).UnixMilli())
	file := ArchiveFile{Zip: zipCSV(t, "unknown.csv", fundingCSV(rows))}
	_, err := parsePerpetualFunding(t.Context(), file, t0, t0.AddDate(0, 1, 0))
	require.ErrorIs(t, err, ErrFundingCoverage)
}

func TestPerpetualFundingRejectsDuplicateTimestamp(t *testing.T) {
	funding := fmt.Sprintf("calc_time,funding_interval_hours,last_funding_rate\n%d,8,0.0001\n%d,8,0.0001\n",
		t0.UnixMilli(), t0.UnixMilli())
	file := ArchiveFile{Zip: zipCSV(t, "duplicate.csv", funding)}
	parsed, err := parsePerpetualFunding(context.Background(), file, t0, t0.AddDate(0, 1, 0))
	require.ErrorContains(t, err, "invalid funding record at row 3")
	require.Empty(t, parsed)
}
