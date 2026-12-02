package api

import (
	"context"
	"fmt"
	"slices"
	"sync/atomic"
	"testing"
	"time"

	"connectrpc.com/connect"
	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/stretchr/testify/require"
	"google.golang.org/protobuf/proto"

	labv1 "tradinglab/engine/internal/gen/lab/v1"
	"tradinglab/engine/internal/store"
	"tradinglab/engine/internal/store/db"
)

type dailyQueryCount struct{ starts atomic.Int64 }

func (c *dailyQueryCount) TraceQueryStart(ctx context.Context, _ *pgx.Conn, _ pgx.TraceQueryStartData) context.Context {
	c.starts.Add(1)
	return ctx
}

func (*dailyQueryCount) TraceQueryEnd(context.Context, *pgx.Conn, pgx.TraceQueryEndData) {}

func TestDailyReviewPositionScaling(t *testing.T) {
	ctx := t.Context()
	market, wall, _, seed := paperFixture(t)
	paper := &Paper{Market: market}
	const unit = paperTestUnit
	_, err := paper.InitializePaperAccount(ctx, connect.NewRequest(&labv1.InitializePaperAccountRequest{
		Capital: usdtP(1000 * unit), MaxLossPerTrade: usdtP(unit),
		MaxOpenLoss: usdtP(100 * unit), MaxSpotExposure: usdtP(500 * unit),
	}))
	require.NoError(t, err)
	spec, ok := paperSpotSpec("BTCUSDT")
	require.True(t, ok)
	st := market.Store
	addPosition := func(i int) {
		t.Helper()
		at := now.Add(-time.Duration(i+1) * time.Hour)
		var opp, entry int64
		require.NoError(t, st.Pool.QueryRow(ctx, `
			INSERT INTO market_opportunities (symbol, rule_version_id, report_id, spec_revision,
				candle_closed_at, observed_at, expires_at, reference_close, reason, snapshot, snapshot_sha256, engine_build_sha256)
			SELECT symbol, rule_version_id, report_id, spec_revision, $2::timestamptz, $2, $2 + interval '1 hour',
				reference_close, reason, snapshot, snapshot_sha256, engine_build_sha256
			FROM market_opportunities WHERE id = $1 RETURNING id`, seed, at).Scan(&opp))
		body, err := proto.Marshal(&labv1.PaperPlan{Account: paperAccountRef(), OpportunityId: opp, Instrument: spotKey(spec)})
		require.NoError(t, err)
		hash := paperPlanHash(body)
		require.NoError(t, st.StorePaperPlan(ctx, db.StorePaperPlanParams{
			Hash: hash, AccountID: paperAccountID, OpportunityID: opp, ExpiresAt: at.Add(time.Hour), Body: body,
		}))
		const qty = unit / 100
		require.NoError(t, st.Pool.QueryRow(ctx, `
			INSERT INTO paper_entries (account_id, opportunity_id, plan_hash, symbol, state, confirmed_at,
				expires_at, next_open_at, quantity, filled_quantity, reserved_cash, exposure_bound, loss_bound)
			VALUES ($1,$2,$3,'BTCUSDT',3,$4::timestamptz,$4 + interval '1 hour',$4,$5,$5,0,$6,$6) RETURNING id`,
			paperAccountID, opp, hash, at, qty, unit).Scan(&entry))
		_, err = st.Pool.Exec(ctx, "INSERT INTO paper_positions (entry_id, quantity, cost_basis, next_open_at) VALUES ($1,$2,$3,$4)", entry, qty, unit, at)
		require.NoError(t, err)
		_, err = st.Pool.Exec(ctx, `
			INSERT INTO paper_execution_events (entry_id, kind, recorded_at, candle_open_at, quantity, cash)
			VALUES ($1,'entry_fill',$2,$2,$3,$4)`, entry, at, qty, unit)
		require.NoError(t, err)
		_, err = st.Pool.Exec(ctx, `
			INSERT INTO paper_postings (account_id,event_key,leg,recorded_at,asset,source,destination,amount)
			VALUES ($1,$2,0,$3,'USDT','available','external',$4), ($1,$2,1,$3,'BTC','external','position',$5)`,
			paperAccountID, fmt.Sprintf("fixture-%d", i), at, unit, qty)
		require.NoError(t, err)
		_, err = st.Pool.Exec(ctx, "UPDATE paper_accounts SET cash_available = cash_available - $2 WHERE id = $1", paperAccountID, unit)
		require.NoError(t, err)
		if i == 0 {
			_, err = st.InsertPaperReduction(ctx, db.InsertPaperReductionParams{
				EntryID: entry, PositionRevision: 1, Quantity: qty, RequestedAt: at, NextOpenAt: at,
			})
			require.NoError(t, err)
		}
	}

	trace := &dailyQueryCount{}
	cfg := st.Pool.Config()
	cfg.ConnConfig.Tracer = trace
	pool, err := pgxpool.NewWithConfig(ctx, cfg)
	require.NoError(t, err)
	t.Cleanup(pool.Close)
	market.Store = &store.Store{Pool: pool, Queries: db.New(pool)}
	review := &DailyReview{Paper: paper}
	read := func(t *testing.T) *labv1.GetDailyReviewResponse {
		t.Helper()
		r, err := review.GetDailyReview(ctx, connect.NewRequest(&labv1.GetDailyReviewRequest{}))
		require.NoError(t, err)
		return r.Msg
	}
	added := 0
	for _, positions := range []int{1, 10, 100} {
		for added < positions {
			addPosition(added)
			added++
		}
		t.Run(fmt.Sprint(positions), func(t *testing.T) {
			fresh := read(t)
			require.Len(t, fresh.GetPositions(), positions)
			require.NotNil(t, fresh.GetPositions()[0].GetPendingReduction())
			require.True(t, fresh.GetReconciliation().GetEventsMatch())
			require.True(t, fresh.GetReconciliation().GetPositionsMatch())
			require.Equal(t, "100000000000", fresh.GetPaperAccount().GetSnapshot().GetEquity().GetValue().GetUnits())
			require.Len(t, fresh.GetExposure(), 1)
			require.Equal(t, "100000000", fresh.GetPositions()[0].GetMarketValue().GetValue().GetUnits())
			account, err := paper.GetPaperAccount(ctx, connect.NewRequest(&labv1.GetPaperAccountRequest{}))
			require.NoError(t, err)
			require.NotEmpty(t, account.Msg.GetRecentReceipts())

			var samples [40]time.Duration
			trace.starts.Store(0)
			for i := range samples {
				started := time.Now()
				read(t)
				samples[i] = time.Since(started)
			}
			slices.Sort(samples[:])
			calls := trace.starts.Load()
			require.EqualValues(t, 12*len(samples), calls)
			t.Logf("%d SQL calls/read, p95 %s", calls/int64(len(samples)), samples[37])
		})
	}
	require.NoError(t, wall.Set(now.Add(2*time.Minute)))
	stale := read(t)
	require.Empty(t, stale.GetExposure())
	require.Equal(t, stalePaperValue().GetUnavailable().GetReason(), stale.GetPaperAccount().GetSnapshot().GetEquity().GetUnavailable().GetReason())
	_, err = st.Pool.Exec(ctx, "UPDATE paper_positions SET quantity = quantity + 1")
	require.NoError(t, err)
	broken := read(t)
	require.False(t, broken.GetReconciliation().GetPositionsMatch())
	require.Equal(t, invalidPaperValue().GetUnavailable().GetReason(), broken.GetPositions()[0].GetMarketValue().GetUnavailable().GetReason())
}
