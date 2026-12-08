# Trading Research Lab

A personal research platform for crypto **spot** trading algorithms. A Go engine imports
market data, runs deterministic simulations and evaluates strategies. A Flutter Web UI
(Persian, RTL) shows the results. Paper trades use a local virtual USDT account and
public market data. All fills are simulated.

> Status: M0–M6 are implemented. The **P0 stabilization gate passed** for
> research candidate `e34975a`. See [phase progress](docs/PROGRESS.md), [P1 progress](docs/P1_STATUS.md),
> [P0 verification](docs/P0_STATUS.md) and [the master plan](docs/Trading_Lab_Master_Plan_FA.md).

## What works today

| Area | What you can do |
|---|---|
| Data | Import Binance public-archive candles, see coverage and quality issues, keep recent bars current from the live REST mirror |
| Reports | Run a strategy on a dataset with walk-forward folds and a hidden holdout, then read metrics, trades, decisions and stress tests |
| Compare | Put reports side by side; assumptions come first, then a conclusion |
| P&L calculator | Recalculate a stored report or a single trade under different fees or slippage |
| Chart | Candles with decision markers |
| Strategies | `hold-cash`, `buy-and-hold`, `trend-ema`, `mean-rev-bands` |
| Market watch | Scan closed hourly candles with a backtested rule and inspect its recorded opportunities |
| Paper | Review and confirm entries, manage positions, reconcile the account and replay journal decisions |

The Library, six-step Experiment Builder, streamed Run Queue and Learning screen are
implemented. Learning includes bounded retraining, forward tests and human-approved
promotion/rollback for research strategies.

The first P0 batch fixes research admission, baseline warm-up, exact comparison, protection
markers and calculator request races. Shared dataset pickers search and page the server
catalog, refresh after import and restore saved selections by dataset ID.
The second P0 batch enforces causal fills and availability-safe history/resampling.
The FIX-04 batch separates period PnL from opening-cohort lifetime PnL, records actual
model creation/freeze/trade-start, and requires complete per-symbol forward coverage.
New evaluations use p0.3. Legacy data/reports remain readable with their recorded semantics;
legacy learning recommendations require a fresh cycle before promotion.

FIX-05 pins new dataset versions to exact candle revisions, makes cancellation durable
across worker races/restarts, and closes unfinished learning candidates atomically.
The additive migration runs on engine startup. New snapshot-format datasets require this
engine version; existing dataset/report IDs and results are preserved. See P0_STATUS.md
for remaining release work and rollback limits.


## Layout

```
engine/     Go module: API, simulator, evaluation, reports, migrations
proto/      API contract (protobuf + Connect); source of Go and Dart types
app/        Flutter Web app
design/     Exported design screens and tokens
docs/       Plan, progress, decisions, metric definitions, UI spec
scripts/    CI and architecture checks
```

## Quick start

Needs Go, Flutter, and PostgreSQL 17+ (Docker or a local install). Full steps, Windows
notes and troubleshooting are in **[docs/START.md](docs/START.md)**.

```sh
make dev-db   # PostgreSQL in Docker (skip if you run your own)
make run      # builds the web app, then starts the engine
```

Open <http://127.0.0.1:8080>. The engine applies database migrations on start.

## Rules the code is built around

Determinism (same inputs give bit-identical results), no look-ahead, fixed-point money,
USDT as the only accounting currency (Toman is display-only), a judge that never imports the
optimizer, recorded attempts, immutable records, holdout discipline, human-only promotion,
and spot only. The full list is in [CLAUDE.md](CLAUDE.md).

## Documents

- [docs/START.md](docs/START.md): setup and first-use manual
- [راهنمای AI Agent](docs/AI_AGENT_FA.md) — اتصال ارائه‌دهنده‌ها، انتخاب مدل و مقایسهٔ تحلیل‌ها
- [docs/IMPLEMENTATION_PLAN.md](docs/IMPLEMENTATION_PLAN.md): scope, architecture, milestones
- [docs/PROGRESS.md](docs/PROGRESS.md): what is done, what is next, open questions
- [docs/METRICS.md](docs/METRICS.md): every metric and formula
- [docs/DECISIONS.md](docs/DECISIONS.md): design decisions (ADRs)
- [docs/UI_SPEC.md](docs/UI_SPEC.md): screens, widgets, routes

## Development

```sh
make gen     # buf + sqlc: regenerate Go and Dart code after editing proto/ or SQL
make test    # go test (race) + flutter test
make lint    # golangci-lint, depguard check, dart analyze
make golden  # golden scenarios; fails on any diff
make ci      # all of the above, plus a stale-generated-code check
```

Run `make lint test golden` before calling any task done.
