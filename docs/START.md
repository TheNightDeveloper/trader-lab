# Start manual

How to install, run and use Trading Research Lab on one computer. The engine only listens
on `127.0.0.1`; it refuses any other address.

## 1. Prerequisites

| Tool | Needed for | Notes |
|---|---|---|
| Go 1.26.4+ | engine | See `engine/go.mod` |
| Flutter 3.47+ with Dart 3.13+ | web app | CI uses Flutter 3.47.4. See `app/pubspec.yaml` for SDK constraints. |
| PostgreSQL 17+ | all data | Docker (below) or a local install |
| Docker | optional DB | only for `make dev-db` |
| `make` | shortcuts | optional on Windows; each step has a plain command |
| gcc | `-race` tests | optional on Windows; run `make test RACE=` without it |
| `buf`, `sqlc`, `goose`, `golangci-lint` | development only | not needed to run the app; generated code is committed |

An internet connection is needed to import candles (Binance public archive) and for live
bars.

## 2. Start the database

**Docker**

```sh
make dev-db
# or: docker compose up -d --wait db
```

This starts PostgreSQL on `127.0.0.1:5432` with user `lab`, password `lab`, database `lab`.
Data persists in the `pgdata` volume.

**Your own PostgreSQL**: create a database and user, then point the engine at it (section 4).

## 3. Run

```sh
make run
```

To run without `make`, start from the repository root and use these commands in
PowerShell:

```powershell
Set-Location .\app
flutter pub get
flutter build web --release --no-web-resources-cdn
Set-Location ..\engine
go run ./cmd/engine
```

Wait for the log line `engine listening addr=http://127.0.0.1:8080`, then open
<http://127.0.0.1:8080>. Stop with Ctrl+C.

On start the engine applies all pending migrations, seeds the instrument list, and (unless
turned off) starts pulling live bars.

**Working on the UI**: build once with `make web`, start the engine, then in another
terminal run `cd app && flutter run -d chrome`. The engine allows CORS from loopback
origins only.

## 4. Configuration

The engine reads `engine.json` from its working directory (`engine/engine.json` if you use
`make run`). A missing file means defaults. The file is git-ignored. Or pass
`-config path/to/file.json`.

```json
{
  "listen": "127.0.0.1:8080",
  "web_dir": "../app/build/web",
  "workers": 4,
  "log_level": "info",
  "database_url": "postgres://lab:lab@127.0.0.1:5432/lab?sslmode=disable",
  "ingest_delay": "2s",
  "research_share": 75,
  "research_memory_mib": 1024,
  "live_symbols": ["BTCUSDT", "ETHUSDT", "SOLUSDT", "BNBUSDT", "XRPUSDT", "ETHBTC"]
}
```

| Key | Meaning |
|---|---|
| `listen` | Must be a loopback IP and port |
| `web_dir` | Built web app; empty string turns off static serving |
| `workers` | Research worker count (the pool arrives in M4) |
| `log_level` | `debug`, `info`, `warn`, `error` |
| `database_url` | PostgreSQL connection string |
| `ingest_delay` | Added to a bar's close time to get when it became available |
| `research_share` | Concurrent research slots as a percentage of CPU count (1..100); this is not an OS CPU quota |
| `research_memory_mib` | Shared conservative active-work budget, default 1024 MiB, valid 16..65536; exhaustion rejects the job with a reason |
| `live_symbols` | Pairs kept current from the REST mirror; `[]` turns live data off |
| `assistant_daily_requests` | Maximum paid OpenAI assistant attempts per UTC day. Default `0` disables OpenAI inference |

### AI Agent connections

For a step-by-step guide with the Persian UI labels, see the [AI Agent user guide](AI_AGENT_FA.md).

Set `TRADINGLAB_AI_AGENT_ENCRYPTION_KEY` in the engine process environment to a
base64-encoded random 32-byte value, then start the engine. Generate the secret
once and keep it outside the repository and database backup. Use the same
secret on restart or restore so the engine can read the stored keys. An existing
AvalAI setup keeps its connection, key, model choices and request history.
Use the same secret value. The old `TRADINGLAB_AVALAI_ENCRYPTION_KEY` name is
also accepted.

On **AI Agent**, add a Chat Completions, Claude or Gemini connection. For
Chat Completions, choose a preset or enter the provider's public HTTPS base URL.
Open the saved connection to fetch its catalog or type in model IDs. For
compatible models that require JSON mode or the older `max_tokens` parameter,
enable the matching option on the model. Set a cap and enable the connection.
Choose a default model and enable AI Agent for interactive requests.

Open a report, the report comparison page, or a saved market opportunity to
compare up to three models across connections. Each fresh attempt uses its own
connection's quota, including provider errors and canceled attempts. Caps
reset at midnight UTC. Strategy drafts also support these model selections.

### OpenAI fallback and Shadow

For interactive use when AI Agent is disabled, or for Shadow, set a positive
`assistant_daily_requests` and provide
`TRADINGLAB_ASSISTANT_API_KEY` in the engine process environment before starting
it. The first adapter uses the pinned `gpt-4.1-mini-2025-04-14` model. An explicit
explanation request sends the instrument symbol, recorded rule-match category,
last candle OHLC, and opportunity validity duration to OpenAI. Successful results
are reused for the same observation, snapshot, model and prompt version.
When the saved candle has a usable low and high on either side of the signal
close, the opportunity assistant shows them as candidate Paper levels. Click
**ساخت پیش‌نمایش Paper** to review the account-adjusted size, risk and estimated
execution cost. The preview records its price source beside those values.
Confirmation happens on the normal Paper review page.

Report review uses the same quota and sends only available out-of-sample return,
drawdown and closed-trade counts. The engine checks the comparison assumptions
before inference. When assumptions differ, it returns the differences locally.

In **کتابخانهٔ قواعد → پیش‌نویس از متن**, include the entry and exit
conditions, base candle interval and capital share as a percentage. Write
periods and thresholds in digits. Submitting sends the typed description to
the selected provider under its quota. A complete draft opens in the standard rule editor
for review and an explicit save. For ambiguous text, edit the description with
the requested details and submit again.

In **اجرای سایه**, select a live-watch symbol and a rule with a current hourly
report. Registration freezes the report's simulation assumptions and starts
at the next UTC hour for seven days. Each observed signal can consume assistant
budget. The simulator processes the recorded prefix on its own timeline, and a
manual stop keeps the observed results available for review.

Enable the user decision track during registration to allow or skip each entry
before its displayed cutoff. The first decision is final. A signal without a
decision by the deadline is skipped on the user track. Existing deployments
retain their originally registered tracks.

The optional `shadow_model_rates` engine setting accepts decimal USDT strings
`input_usdt_per_million` and `output_usdt_per_million`. A new deployment freezes
these rates for its operational cost estimate. The estimate uses the provider's
recorded token counts at the configured rates. Unknown usage is shown separately.

### Seven-day live acceptance

Before starting the P4 acceptance run:

- [ ] Create an [OpenAI API key](https://platform.openai.com/api-keys).
- [ ] Set `TRADINGLAB_ASSISTANT_API_KEY` in the engine process environment and
  keep the key out of repository files. Set `assistant_daily_requests` to a
  positive daily limit in the engine config, then start or restart the engine.

Register the chosen hourly rule and symbol with the intended AI request cap
and model rates already configured. Enable the user track at registration if
user decisions should be included. Keep the same engine build and a live
feed running through the last hour's displayed decision cutoff.

Record the deployment ID at registration. At the end, record its final state,
captured hours (168 for a complete run), entries and closed trades by track,
net P&L and deltas against the baseline, model attempts, unknown token usage
and estimated model cost. Keep the baseline visible regardless of the result.
If the run stops at a gap, build change or explicit stop, keep its observed
prefix and register a fresh run for the complete observation window.

Open **Daily Review (مرور روزانه)** from the sidebar to review the engine's
current UTC day. It links to Paper receipts, the reports that support observed
opportunities, the selected Shadow deployment, and data-quality issues.
Enable the in-app reminder on the review page if desired. Marking the day as
reviewed clears its reminder across sessions. The next UTC day starts unread.

## 5. First use

The sidebar and all text are in Persian. Screen names below are the sidebar labels.

1. **Import data (داده).** Choose symbols, a date range (UTC, `YYYY-MM-DD`), a timeframe
   (`1m`, `15m`, `1h`, `4h`, `1d`) and a gap policy (`flag`, `stop` or `ffill`). Start the
   import and watch the progress. Each import creates a content-addressed dataset. The
   same inputs give the same dataset. Check the coverage timeline and quality issues
   before trusting it.
2. **Run a report (گزارش‌ها).** Pick a strategy and dataset, set capital, fee and slippage
   (in basis points), number of folds and holdout share. Defaults are 10,000 USDT, 10 bps
   fee, 5 bps slippage, 4 folds, 20% holdout. Strategy parameters can be edited. Creating
   a report takes about a second for a few months of hourly bars.
3. **Read the report.** Numbers are USDT. A metric with too few samples shows as invalid
   with a reason, not as a number. The report includes the benchmark (buy-and-hold),
   stress tests, parameter neighbourhood, trades and decisions. Opening the final holdout
   result is logged, so look at it once you have decided what to test.
4. **Compare (مقایسه).** Select reports to compare. Assumptions are shown first. Reports
   built on different data or costs say so before any conclusion.
5. **P&L calculator (ماشین‌حساب سود و زیان).** Recalculate a stored report or a single trade
   with other fees or slippage. With the original inputs it reproduces the original net
   exactly.
6. **Chart (نمودار).** Candles with decision markers.
7. **Settings (تنظیمات).** Enter the `USDT/TOMAN` rate by hand. Toman is for display only.
   Changing the rate never changes a USDT value or a stored report.

Reports are immutable. If a fix changes how numbers are computed, old reports keep their
old numbers, and "Reproduce" on them reports the difference.

### Paper trading

1. Open **حساب مجازی** and create the local USDT account with capital and risk limits.
2. In **داده**, prepare a one-hour dataset for a USDT spot pair enabled in `live_symbols`.
   Open **کتابخانهٔ قواعد**, save a template or draft and run a backtest for that pair.
3. Review the report evidence, return to the saved version and choose
   **بررسی این نسخه در دیدبان**. Select the pair and enable the automatic scan to
   follow each newly closed hour while the engine runs.
4. In **دیدبان بازار**, expand a valid opportunity to read its condition and evidence.
   Open its Paper plan, enter the stop and target, and check size, costs and risk before
   confirming. The engine opens a durable simulated-order receipt.
5. Use the Paper account for open positions and risk controls. Use the journal to
   reopen receipts, add a personal note or replay the recorded decision step by step.

The engine keeps running after the browser closes. Stale market data blocks new entries.
The local database retains receipts, positions and the journal across engine restarts.

## 6. Tests and checks

```sh
make test      # engine (race) and app tests
make lint      # linters and the import-rule check
make golden    # golden scenarios
```

Database tests need the running PostgreSQL from section 2.

**Without `make` (Windows)**

Run from the repository root with PostgreSQL running. `REQUIRE_DB=1` turns an
unreachable database into a test failure.

```powershell
$env:REQUIRE_DB = '1'
Set-Location .\engine
go test -count=1 -p=1 ./...
go test -run Golden ./...
Set-Location ..\app
flutter test
dart analyze --fatal-infos
```

## 7. Troubleshooting

| Symptom | Fix |
|---|---|
| `database (...)`: connection refused | PostgreSQL is not running or `database_url` is wrong. Run `make dev-db`, or check your service |
| `listen "...": only loopback IPs are allowed` | Set `listen` to `127.0.0.1:<port>`. Remote access is out of scope for v1 |
| Port 8080 already in use | Change `listen` in `engine.json` |
| Blank page or 404 at `/` | The web app is not built. Run `make web`, and check `web_dir` points at `app/build/web` |
| Live status shows off or stale | `live_symbols` is empty, or the network is down. The status block in the sidebar shows the state |
| `-race requires cgo` | Install gcc, or run `make test RACE=` |
| Research memory budget exhausted | Retry after other work completes, shorten the dataset range, lower research parallelism, or deliberately increase `research_memory_mib` for the machine; the estimate is not an RSS cap |
| `make: command not found` | Use the plain commands in sections 3 and 6 |
| Generated code stale (CI) | Run `make gen` (needs `buf` and `sqlc`) and commit the result |

Archive imports also share this budget. Daily fallbacks are processed one file at a time;
ZIPs above 64 MiB, inflated CSVs above 32 MiB, numeric lines above 4096 bytes or files above
44,640 bars are rejected without accepting a prefix. A later-file failure keeps earlier
valid imported files; re-running the range resumes idempotently. Import memory admission
adds a conservative 384 MiB archive workspace to the raw-range estimate, so very low budgets
can reject an import even when its compressed download is small.

## 8. Reset

To wipe all data and start clean (this deletes every dataset and report):

```sh
docker compose down -v
```
