package data

import (
	"testing"
	"time"

	"github.com/stretchr/testify/require"

	"tradinglab/engine/internal/store/storetest"
)

func TestImportPerpetualMonthPublishesAtomically(t *testing.T) {
	st := storetest.Open(t)
	ctx := t.Context()
	last, mark := series(31*1440), series(31*1440)
	mark[1439].C.V = mark[1439].L.V
	const root = "/data/futures/um/monthly/"
	files := map[string][]byte{
		root + "klines/BTCUSDT/1m/BTCUSDT-1m-2024-01.zip":            zipCSV(t, "last.csv", csvFor(last)),
		root + "markPriceKlines/BTCUSDT/1m/BTCUSDT-1m-2024-01.zip":   zipCSV(t, "mark.csv", csvFor(mark)),
		root + "fundingRate/BTCUSDT/BTCUSDT-fundingRate-2024-01.zip": zipCSV(t, "funding.csv", fundingCSV(fundingMonthRows())),
	}
	srv := archiveServer(t, files, false)
	im := Importer{Store: st, HTTP: srv.Client(), BaseURL: srv.URL, Delay: delay}
	_, err := st.Pool.Exec(ctx, "ALTER TABLE perpetual_funding_rates ADD CONSTRAINT fixture_failure CHECK (rate >= 0)")
	require.NoError(t, err)
	_, err = im.ImportPerpetualMonth(ctx, t0)
	require.ErrorContains(t, err, "fixture_failure")
	for _, table := range []string{"perpetual_months", "perpetual_minutes", "perpetual_funding_rates"} {
		var rows int
		require.NoError(t, st.Pool.QueryRow(ctx, "SELECT count(*) FROM "+table).Scan(&rows))
		require.Zero(t, rows, table)
	}
	_, err = st.Pool.Exec(ctx, "ALTER TABLE perpetual_funding_rates DROP CONSTRAINT fixture_failure")
	require.NoError(t, err)
	row, err := im.ImportPerpetualMonth(ctx, t0)
	require.NoError(t, err)
	require.Len(t, row.ID, 64)
	require.Equal(t, BinanceUSDMBTC, row.Instrument)
	require.EqualValues(t, len(last), row.MinuteCount)
	require.EqualValues(t, len(fundingMonthRows()), row.FundingCount)
	retry, err := im.ImportPerpetualMonth(ctx, t0)
	require.NoError(t, err)
	require.Equal(t, row, retry)

	days, err := st.PerpetualDailyCloses(ctx, row.ID)
	require.NoError(t, err)
	require.Len(t, days, 31)
	require.Equal(t, last[1439].C.V, days[0].LastC)
	require.Equal(t, mark[1439].C.V, days[0].MarkC)
	var at time.Time
	require.NoError(t, st.Pool.QueryRow(ctx, "SELECT available_at FROM perpetual_minutes WHERE month_id = $1 AND open_time = $2", row.ID, t0).Scan(&at))
	require.True(t, at.Equal(t0.Add(time.Minute+delay)))
	var spotRows int
	require.NoError(t, st.Pool.QueryRow(ctx, "SELECT count(*) FROM candles").Scan(&spotRows))
	require.Zero(t, spotRows)

	im.Delay += time.Second
	next, err := im.ImportPerpetualMonth(ctx, t0)
	require.NoError(t, err)
	require.NotEqual(t, row.ID, next.ID)
	original, err := st.ReadPerpetualMonth(ctx, row.ID)
	require.NoError(t, err)
	require.Equal(t, row, original)
}
