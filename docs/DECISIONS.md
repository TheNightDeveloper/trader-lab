# Decisions (ADR log)

Short records: context, decision, consequences. Newest at the bottom.

## ADR-001 Market data source
Decision: no Wallex. Binance public archive for history, public WebSocket closed klines for live data. No account or keys in v1.
Consequence: real execution (Phase 2+) needs a separate venue decision; account restrictions for the user's region are a product risk.

## ADR-002 Accounting currency
Decision: USDT for all accounting, risk and comparison. Non-USDT pairs valued via cross rates available at the time.
Consequence: labels and reports say USDT, not USD.

## ADR-003 Toman display
Decision: display-only conversion using a dated USDT/TOMAN rate, entered manually in v1. Unit name TOMAN (1 TOMAN = 10 IRR). Reports store the rate ID they used.
Consequence: rates never affect research results; automating the source later only changes the `source` field.

## ADR-004 v1 scope
Decision: engine + self-learning loop + UI. Paper trading replaced by forward tests in the same simulator. Orders, risk/behavior gates, journal and market context move to Phase 2.

## ADR-005 Stack
Decision: Go engine (single binary, localhost only), PostgreSQL, protobuf + Connect API, Flutter Web (RTL, desktop-first), KLineChart via HtmlElementView.
Open: Dart Connect client and KLineChart interop to be confirmed by M0 spikes.

## ADR-006 API transport: Connect over HTTP/1.1 (M0 spike)
Context: the Flutter Web client needs server streaming (HealthService.Watch, later run progress).
Decision: keep Connect. `connectrpc` 2.0.1 for Dart with the fetch transport (`package:connectrpc/web.dart`), `protoc_plugin` 25 + `protoc-gen-connect-dart` run locally through buf. Verified in Chrome: the built app served by the engine shows live HealthService stream values in the sidebar. No gRPC-web or OpenAPI/SSE fallback is needed.
Consequence: stream messages are wrapped in `<Rpc>Response` (buf STANDARD lint). The Dart client reconnects forever with capped backoff (Riverpod's default retry gives up after 10 tries).

## ADR-007 Candle chart: KLineChart 10 via HtmlElementView (M0 spike)
Decision: KLineChart 10.1.0 vendored in `app/web/vendor/` (no CDN), wrapped by one adapter, `CandleChart` (`core/widgets/candle_chart*.dart`, `dart:js_interop` + `package:web`). Bars cross the adapter as `Decimal` and become JS numbers only for drawing.
Findings: (1) `<html dir="rtl">` breaks Flutter's platform-view positioning; RTL is set only inside Flutter. (2) The element is created detached, so the chart is created on the first ResizeObserver callback with real width; later callbacks call `resize()`. Verified with headless Chrome: the chart fills its card, LTR inside the RTL page, with token colors.
Open: hover/crosshair and live window resize still need a manual check in a real browser (headless screenshots can't drive the pointer).

## ADR-008 HTTP server: Echo v5
Decision: user's choice. Echo v5.4.2 hosts the Connect handlers (`echo.WrapHandler`), serves the built app with Static middleware in HTML5 mode (deep links → index.html; `os.DirFS(web_dir)`), and CORS only for loopback origins (for `flutter run`). Echo's Response supports Flush, so Connect streaming works through it (tested).
Consequence: one more dependency in the engine; the loopback-only bind is still enforced by config validation.

## ADR-009 Frontend motion and responsive layout
Decision: user's request for a smooth, polished UI. Packages: `flutter_animate` (entrances, status pulse), `flutter_staggered_animations` (sidebar list), `animations` (fade-through page transitions), `skeletonizer` (loading skeletons per UI_SPEC), `responsive_framework` (MOBILE <600, TABLET 600–1199, DESKTOP ≥1200 from UI_SPEC §4).
Rules: durations come from `AppMotion` in tokens; `AppMotion.of(context, d)` returns zero when the OS asks for reduced motion. Motion never carries meaning on its own.

## ADR-010 Live data over REST polling, not WebSocket
Context: plan M1.6 says WebSocket; Go's stdlib has no WebSocket client and api.binance.com answers 451 from this network. The public mirror data-api.binance.vision works through the local proxy.
Decision: poll /api/v3/klines on the mirror ~2 s after every minute close; closed bars only; page through backfills; resume from the last stored bar after failures. No new dependency.
Consequence: 6–8 s steady latency (fine for 1m research). Switching to the kline WebSocket stream is a contained change in `data.Live` if sub-second latency is ever needed (would add `coder/websocket`).

## ADR-011 Availability of live and backfilled bars
Decision: a live bar's AvailableAt is when the engine actually received it, never earlier than close + ingest_delay. Bars backfilled after an outage are therefore late, and as-of reads during the outage do not see them. Outages are stored as `outage` quality issues.
Consequence (updated by ADR-046): same-value archive reimports cannot backdate an existing
AvailableAt. Later availability or closure corrections are separate immutable revisions.

## ADR-012 Bitemporal candles and content-addressed datasets
Decision: candle rows are never updated. A source correction inserts revision+1. Live reads
filter AvailableAt. Legacy datasets reconstruct from ingested_at <= known_at and verify the
spec/bar hash. New format-1 datasets use exact revision membership and a separate hash
namespace (ADR-046); known_at is provenance rather than their membership definition.
Consequence: old versions stay readable after corrections; re-importing identical data gives the same id.

## ADR-013 Fixed scale 8 for prices and quantities
Decision: every price, quantity and coin amount is stored at scale 8 (Binance's precision for all v1 pairs); tick and lot sizes are expressed at the same scale. TOMAN display rates use scale 2.
Consequence: archive values are exact; USDT amounts cap near 92e9 per value (int64), far above research needs.

## ADR-014 Exact leg arithmetic, rounding against the trader
Decision: every leg is integer math at scale 8 with fixed rounding directions (costs and fees up, proceeds down). Gross is the difference of rounded leg ref values; slippage and fees are sums of rounded leg values; net is cash out minus cash in. The identity net = gross − slippage − fees is algebraic, not approximate.
Consequence: gross can differ by a unit from `qty × (exit − entry)` computed in one step; METRICS.md defines gross the way the ledger computes it.

## ADR-015 Simultaneous signals settle in symbol order from free cash
Context: plan M2.3 mentions reservations. With one goroutine and batch phases, fills at the same instant already happen in a fixed order (symbol), and each buy can only spend free cash (balance minus coins backing positions).
Decision: no reservation system; deterministic sequential settlement. A BTCUSDT position's BTC never funds ETHBTC; trading ETHBTC needs free BTC (e.g. `Config.Holdings`).
Consequence: earlier symbols get priority when cash is short; visible in the golden `simultaneous-two-pairs`.

## ADR-016 Decision records live in the run result until runs are persisted
Decision: every intent and its outcome (filled, rejected, expired, superseded, no_change, unfilled) with the input bar reference and model/recipe IDs is part of `sim.Result`. The `decisions` table is written together with run results when reports and the attempt registry arrive (M3/M4).
Consequence: M2 has no DB writes; the golden files are the record of decisions for now.

## ADR-017 Walk-forward as one continuous run, sliced into folds
Context: separate per-fold runs restart from flat with fresh capital, so folds do not add up to the report and positions are cut at artificial boundaries.
Decision: one continuous out-of-sample run (warm-up gated), folds are windows of it; the holdout is its own run. In M5 the retrained model of each step feeds intents into the same continuous run.
Consequence (updated by ADR-044): period PnL = Σ fold period PnL, while cohort lifetime
PnL = Σ opening-cohort trade nets through the run end. These two ledgers need not be equal
at an intermediate observation boundary. Fold "train" windows matter once models train (M5).

## ADR-018 Integer statistics, including Sharpe
Decision: no float anywhere in metrics; Sharpe uses math/big with integer square roots (10⁶ extra precision) and is truncated at 2 decimals. The no-float guard covers sim, money and metrics.
Consequence: identical digits on every platform; Sharpe can differ from a float implementation in the last digit (documented test against a float reference).

## ADR-019 Break-even exit follows the engine fee model
Decision: break-even exit = entry × (1 + s)(1 + f) / ((1 − s)(1 − f)), not the plan formula with (1 − f)², because the engine charges the buy fee on top in the quote asset rather than from the bought coins.
Consequence: the calculator and the simulator agree; METRICS.md records the difference.

## ADR-020 Reports are synchronous until the job queue exists
Decision: CreateReport evaluates inside the request (main, holdout, 3 stress, ≤9 neighbourhood cells, 2 benchmarks run in parallel; 0.4 s for 6 months of 1h bars). M4 moves this onto the research queue with progress events and attempt records.
Consequence: very large 1m datasets can make the request slow in M3; no attempt registry yet.

## ADR-021 Intent TTL scales with the timeframe
Decision: an unset TTL is (latency + 9) bars of the input timeframe (10 minutes on 1m bars, as before). A fixed 10 minutes expired every intent in the +1 latency stress on 1h bars.
Consequence: golden scenarios unchanged; stored specs keep 0 = automatic, so reproduction is deterministic.

## ADR-022 The research queue lives in PostgreSQL
Context: a search must survive an engine kill without losing attempt records or duplicating
committed results. Decision: attempts are rows, claimed with `FOR UPDATE SKIP LOCKED`;
result writes are atomic. Recovery and claim fencing are refined by ADR-047.
Consequence: computation is at least once after interruption, never claimed exactly once.
One durable attempt row remains per sequence, with retries visible through runs.

## ADR-023 One limiter for all research work
Decision: `jobs.Limiter` holds the research share of CPUs (default 75%, always leaving one core). Search attempts take one slot each; a quick report (CreateReport) takes all slots; a P&L recalculation takes one. Health, data ingestion and the API never take a slot.
Consequence: a quick report waits for running attempts; a 500-attempt search delays health updates by under 10 ms (`search/TestHealthStaysOnTimeDuringLargeSearch`). Supersedes the "synchronous" part of ADR-020 only in that reports now share the cap.

## ADR-024 The display rate is cached in memory
Context: the health stream read the latest FX rate from the DB every tick; under full research load that took up to 1.2 s.
Decision: `api.Fx` keeps the latest display rate in memory, loaded once and invalidated by AddRate.
Consequence: health ticks do no DB work; a rate added directly in SQL shows after restart only.

## ADR-025 Attempts run a light evaluation; only the winner gets a full report
Decision: each attempt runs the continuous OOS evaluation only (no holdout, stress, neighbourhood or benchmarks). After selection the winner, and only the winner, is evaluated fully and stored as a report with a deterministic id.
Consequence: searches are fast and never peek at the holdout; the holdout of the chosen candidate is still behind the logged "show" action.

## ADR-026 Builder maps goals onto objective + constraints
Decision: the Builder offers three goals instead of raw metric pickers: highest return with a drawdown cap (total_return ↑, max_drawdown ≤ cap), smallest drawdown with a return floor (max_drawdown ↓, total_return ≥ floor), best Sharpe with a drawdown cap. Every goal adds `closed_trades ≥ N` (default 10). The caps live under "advanced".
Consequence: fewer choices for the user; the engine definition stays general, so M5 or a later "custom" goal can use any metric.

## ADR-027 Training happens outside the judge; strategies only predict
Decision: `model/train` fits one model per walk-forward step before a run; the recipe strategy receives the schedule of models and uses, for each bar, the latest model whose as-of is not after the bar's open. eval gains `RunSplit` for a prebuilt strategy and never trains.
Consequence: invariant 5 holds (depguard probe for model/train passes); "train once on all history" cannot be expressed, because a step that trains past its serve time is rejected.

## ADR-028 Features are windows of the past, shared by training and prediction
Decision: every feature is a function of the bars up to and including the current one (bounded lookback), used both to build training rows and to predict in the simulator. RSI uses simple averages (not Wilder) to stay window-bounded.
Consequence: appending future bars cannot change a past feature or prediction (`strategy/TestFutureRowsDoNotChangePastDecisions`); feature cost is O(lookback) per bar.

## ADR-029 Only frozen models are stored
Decision: model_artifacts holds the challenger and baseline frozen at each cycle (content-addressed). Per-fold models are deterministic from recipe, dataset and steps, so they are recomputed rather than stored.
Consequence: the registry stays small; reproducing a cycle's walk-forward means retraining (seconds).

## ADR-030 The forward test runs in real time on bars after the freeze
Decision: a cycle freezes its challenger at the end of its data and waits (state `forward_test`, durable across restarts) until the configured number of days of new bars has arrived; the scheduler re-evaluates both contenders every tick and decides when complete. Forward data used in a decision marks `consumed_until`; later cycles may train on it but their test windows start after it.
Consequence: a recommendation takes at least the forward length (default 14 days); one open cycle per algorithm, so a waiting recommendation blocks the next scheduled cycle (it is not recorded as skipped).

## ADR-031 Promotion jumps straight to active, as a user decision
Decision: approving a recommendation records the challenger's recipe as a version in state active (or re-activates an existing version with the same recipe), stops the previous active version and points the algorithm's active model at the challenger's frozen model, all in one transaction with lifecycle events by "user" and a promotions row. Rollback restores the pair the last promotion replaced, only if it is still active.
Consequence: the library's one-step-at-a-time rule applies to manual moves; a learning promotion has passed walk-forward, forward test and the gate instead. Failed, interrupted or restarted cycles never touch the active pair (`loop/TestWorseChallengerAndInterruptionsLeaveTheChampion`).

## ADR-032 Learning algorithms are not searched in experiments
Decision: experiments reject algorithm versions with a recipe; the Builder hides them. Their candidates come from the cycle's bounded variants instead.
Consequence: no grid search over recipes yet; parameter search stays for rule strategies.

## ADR-033 The chart draws engine values through custom indicators
Decision: KLineChart's built-in indicators are not used. For each engine indicator the adapter registers a template whose `calc` returns the engine's values per bar (looked up by timestamp) and computes nothing; markers are custom overlays with click handlers. Chart indicators come from `strategy.ComputeIndicator`, which reuses the strategies' EMA and Bollinger code.
Consequence: what the chart shows is what the strategy traded on (parity test); KLineChart stays replaceable behind `CandleChart`.

## ADR-034 Recent dataset versions are cached in memory
Context: GetChart and GetDecision reloaded and re-hashed a whole dataset per call; under load GetChart's p95 reached 1.26 s.
Decision: the report service keeps the 4 most recently used dataset versions after one verified load. Versions are content-addressed and immutable, so the cache cannot be stale; callers share the bars read-only (checked: nothing writes into input bars).
Consequence: GetChart p95 65 ms, GetReport 59 ms under the same load; up to 4 datasets of memory (about 70 MB for four 100k-bar datasets, ~176 bytes per bar).

## ADR-035 The engine takes the nightly backup; restores are manual and verified
Decision: the engine runs `pg_dump` once a day (written aside, renamed when complete, newest 14 kept). Restoring is a documented manual step followed by `cmd/verifydb`, which re-hashes datasets and model artifacts. The drill restores into a throwaway UTF8 cluster started as the current OS user.
Consequence: backups need no external scheduler; `pg_dump` must be on PATH. The drill never needs privileges on the real server. Its first run found that a default Windows cluster (WIN1252) cannot hold the Persian text; restore targets must be UTF8 (docs/BACKUP.md).

## ADR-036 Release checks are tests
Decision: the release gate's cross-cutting promises are tests that run with the suite: an AST scan proves every outbound request is a GET and no code or RPC names an order or account endpoint (with a planted-probe test that the scan is live); a scheduled learning cycle runs to its decision with no manual call; every route renders at 390 px.
Consequence: a change that adds an order path, breaks unattended learning or overflows a phone layout fails `make test`.


## ADR-037 Research admission is weighted and atomic (P0)
Context: taking every slot one at a time lets two report requests each hold a partial
reservation forever. Cancelled contexts could also win a free-slot select.
Decision: reuse the existing x/sync weighted semaphore; Acquire requests one slot and
AcquireAll requests the entire research capacity in a single admission. FIFO waiters
prevent smaller jobs from bypassing an exclusive waiter. Public callers and CPU limits
stay the same.
Consequence: cancellation frees the request without partial reservations. A full evaluation
can delay later small research jobs; health and other control traffic remain outside it.
Reproduce/forward admission and memory budgets remain separate P0 work (F07).

## ADR-038 Warm-up and evaluation versions (P0)
Context: buy-and-hold consumed its first purchase during the gated warm-up, leaving the
selected strategy flat in both OOS and holdout. The separately sliced benchmark was unaffected.
Decision: gated evaluation supports an optional Warmup method. Buy-and-hold has no
indicators to warm and leaves its purchase state intact until trading is allowed. Indicator
strategies retain their existing warm-up behavior. New evaluations record `p0.1` in their
JSON specification; full-run cache schema 2 includes that evaluation version.
Consequence: historical JSON is still readable and never rewritten. Legacy reports get a
read-time badge and cannot be ranked as comparable to current evaluations. Create a new
report to evaluate with the correction; Reproduce can legitimately report a difference.
This does not change the simulator's price/timing contract or regenerate its golden files.
Causal fills and period/cohort metrics still require later P0 changes and new version bumps.


## ADR-039 Causal bar-open fills and availability-safe history (P0 FIX-02)
Context: checking whether a candidate candle closed after a decision still allowed its
open to precede the decision by the ingest delay. Prefix History also exposed unavailable
older candles when a later candle arrived first; a backfill could rewind the last mark.
Decision: retain the configured target-index latency floor and require OpenTime >= decision
AvailableAt, within TTL. New report JSON records fill_model causal-next-open/v1 and evaluation
p0.2 (the existing cache key includes the latter). History has a sorted observed-only buffer
while there are holes, reverting to the allocation-free source prefix when complete. Latest
close is chosen by highest observed index; equity points use availability time. A candle
older than the latest position change cannot retroactively trigger its protection.
Consequence: with a 2-second ingest delay, the immediate next 1m open is ineligible; the next
eligible open supplies the reference price. Zero-delay equality remains allowed. Historical
reports remain unchanged, but older-version reports are labeled legacy on read. F04/F05 and
cross-asset execution capability are separate pending work, not certified by this batch.

## ADR-040 Version resampling reconstruction in dataset manifests (P0 FIX-02)
Decision: new snapshots store resample_version 2, whose availability includes every member
and, for partial buckets, the later candle proving closure. Old absent/version-1 manifests
retain their exact legacy reconstruction; unknown versions fail explicitly. Content hashes
remain hashes of actual bars; dedup returns the stored first-creation manifest version.
Consequence: old datasets stay loadable without a migration or rewrite. They retain legacy
availability semantics: create/import a new version for corrected aggregation. The known_at
snapshot-membership race remains FIX-05 work; this version field does not solve it.

## ADR-041 Golden changes preserve scenario coverage (P0 FIX-02)
Decision: regenerate all 11 expected outputs under the declared causal contract. Before any
golden write, assert signal fills never predate their decisions and retain purpose checks
for round-trip, partial close, ambiguous stop, gap expiry, and unfinished final decisions.
Round-trip reference now buys at 00:02 for 102 and sells at 00:05 for 110, not 00:01/00:04;
net is +75.20090400 USDT. All scenario fill counts remain unchanged. Exact Decimal auditing
independently checked gross - fees - slippage = net for every golden trade.
Consequence: the noise-based learning integration fixture needs persistence across the
longer causal execution horizon; its synthetic hourly autocorrelation changes 0.6 to 0.9.
All promotion gate thresholds and the deliberately worse challenger assertions stay intact.
This fixture validates lifecycle paths, not evidence of profitability or actual market data.

## ADR-042 Validate causal training inputs and version new fits (P0 review)
Context: a sample inherited only its final feature bar's availability, hiding late earlier
dependencies. Public Fit also accepted rows outside its declared window and malformed numbers.
Decision: use maximum availability of the trailing feature window and both label endpoints;
omit unavailable rows. Validate fit windows, row dimensions, finite values and model/scaler
shape before use. New artifacts include training_version causal-features/v1 in their hash.
Consequence: valid legacy models retain exact IDs; new fits have a distinct semantic version.
Older binaries may reject new artifact IDs because they omit the added field when hashing.
Reports are not rewritten and evaluation remains p0.2. Economic label/fill alignment and
actual model-created/freeze timing remain separate work; this field does not solve either.

## ADR-043 Fail closed on incomplete search selection (P0 review)
Decision: a candidate must cover each registered dataset exactly once with a completed,
eligible result and canonical metric scale. Sort candidate IDs for ties; sum objectives with
big.Int and round the mean half-even, so valid int64 inputs cannot overflow their mean.
Consequence: ordinary valid experiments keep their selection rule. Incomplete, duplicate,
foreign or incomparable results cannot win. Stored historical experiment results are unchanged.
This is independent of transaction/recovery work in FIX-05 and accounting overflow elsewhere.

## ADR-044 Period attribution and observed accounting (P0 FIX-04, 2026-11-02)
Decision: evaluation p0.3 defines net_pnl (also exposed as period_pnl) as the change
between the last equity marks known at/before each boundary. Observed events in (From, To]
belong to exactly one period. Gross = period net + observed fees + observed slippage.
The opening cohort remains [From, To), with a separately labeled cohort_lifetime_pnl
through the complete run's end. Only valid period PnL over identical windows determines
walk wins. Trade counts/stats belong to the opening cohort and exclude closes not yet
observed; period exposure includes positions carried from earlier cohorts.
Consequence: future exits can change lifetime cohort PnL but cannot revise a past period's
score. Sim transient snapshots retain open-position marks and execution observation times;
they are excluded from canonical JSON. All existing simulator golden files stay unchanged.
New period aggregates use wide sums and report overflow as invalid. This does not resolve
every pre-existing accounting overflow path. Old reports remain immutable, carry legacy
warnings, and compare as different evaluation contracts. Regenerate rather than rewrite them.

## ADR-045 Actual freeze and common forward coverage (P0 FIX-04, 2026-11-02)
Decision: cycle documents separately persist training_cutoff, model_created_at, freeze_at
and trade_start. Final fits use data/labels ready at the cutoff, but serve only from their
actual completion clock reading (artifact AsOf, resealed before persistence). Freeze is read
after both model records exist; trading starts at the first timeframe boundary at/after it.
Historical walk-forward fits remain as-of simulations, distinct from prospective evidence.
Forward end is fixed at trade_start + configured days, including on a late scheduler tick.
Count only the common contiguous prefix of complete, real, available bars for every symbol;
a missing minute, partial aggregate, synthetic fill or unavailable bar keeps the gate pending.
Final training and forward each hold a research slot; forward checks its projected bar budget
before loading. Legacy forward cycles close as failed, and old recommendations stay readable
and rejectable but cannot promote under superseded evidence.
Consequence: elapsed time alone cannot approve a challenger. Corrections/snapshot membership,
full raw-ingest memory budgets and atomic lifecycle transitions remain separate P0 work.

## ADR-046 Pin persistent dataset revision membership (P0 FIX-05, 2026-11-02)
Context: a transaction can stamp ingested_at before a cutoff yet commit after snapshot
creation. A later timestamp-filtered load can then select a revision the creator never saw.
Decision: migration 00006 adds dataset_members with foreign keys to exact raw 1m candle
revisions. New format_version 1 snapshots select, resample, hash, register members and save
the manifest in one repeatable-read transaction. Dedup serialization conflicts retry boundedly.
The dataset/snapshot/v1 hash covers spec, raw and resampled canonical values, close times
and revision identities; corrections hidden by aggregation still produce a different ID.
Load uses membership only, verifies member/output counts and recomputes the hash. No fallback
to a newer cutoff on missing members. Legacy format-0 IDs/manifests keep their reconstruction.
Ingest serializes revision allocation per symbol; first creation of a month partition is
serialized across symbols. Availability and closure corrections are revisioned, while
AvailableAt never moves earlier through reimport. No existing financial record is rewritten.
Consequence: one member row per raw candle adds storage and load work. Raw-memory budgets,
retention and full report build/instrument/policy provenance remain separate work. Older
binaries cannot load format-1 snapshots; keep a compatible engine with retained new data.

## ADR-047 Durable cancellation and claim-fenced completion (P0 FIX-05, 2026-11-02)
Decision: cancel marks an experiment and all its queued/running attempts terminal in one
transaction. Scheduler notification is an optimization to stop CPU work, not a correctness
condition. Each claim has a fresh token; workers re-read state after registering their
cancellation handler. Completion/failure requires the current running token; completed rows
are never overwritten by stale workers. Startup requeues interrupted running/paused work,
but cancels orphans belonging to terminal experiments. The runs counter preserves retries.
A dedicated per-schema scheduler session lock precedes recovery; another scheduler cannot
steal live claims. Shutdown waits for workers before releasing the session. This is a local
single-engine policy, not a distributed exactly-once service. Learning recovery still follows
the configured single learning-engine deployment.
Learning finish/recovery cancels queued candidates and closes the cycle in one transaction;
completed candidate results stay immutable. Actual registry counts repair a partial generation
checkpoint, and a late candidate result cannot revive a cancelled row. A failed final cycle
write rolls back candidate cancellation too.
Consequence: raw compute can repeat after a crash, but obsolete claims cannot replace newer
results. Full algorithm/version/model lifecycle locking remains F15, not established here.

## ADR-048 Bound raw inputs before materialization (P0 F07, 2026-11-02)
Context: a small hourly/daily output can hide a large minute-candle allocation, and checking
learning bars after loading is too late. Reproduce also bypassed the research limiter.
Decision: reuse weighted whole-share admission for Reproduce. Collection takes one slot and
releases it before training acquires its slots. A shared 1,000,000 raw-minute range cap is
checked before data reads/imports; reports and learning check aggregate raw costs. All three
raw readers use SQL cap + 1 and fail closed on overflow; snapshot counts/hashes never use
truncated input. Caches also limit total retained bars, and strategy periods are 1..1000.
Consequence: no stored record/version changes. Sparse or historical oversized ranges cannot
be materialized under this engine, though their metadata and saved figures remain readable.
Use smaller new versions. The bound is deliberately conservative and does not establish a
hard global RSS limit, fitting cancellation or CPU deadline. F07/P0 remain open in that scope.

## ADR-049 Explicit server permission for research (P0 F08, 2026-11-02)
Context: starting capital in USDT does not implement quote funding for a non-USDT pair.
Decision: one registry gate permits known USDT-quoted symbols for application research.
Recheck it before report evaluation/replay, experiment planning and queued cache reuse,
stored learning execution and promotion evidence. Keep data/chart reads and low-level FX
and simulator fixtures general. GetOverview adds per-symbol supported/reason fields; the
UI requires affirmative permission, shares a filtered dataset provider and blocks stale
drafts. Missing capability fields or failed responses grant no execution permission.
Consequence: stored results stay immutable/readable; unsupported recomputation fails clearly.
The new UI needs a compatible engine for execution. Supported numerical outputs and their
versions are unchanged. Full cross-asset execution requires quote funding/holdings and
independent accounting tests in its later capability phase; display conversion is insufficient.

## ADR-050 Share localization delegates across extracted UI libraries (2026-11-02)
Context: material_ui and flutter_localizations export different GlobalMaterialLocalizations
types with the same name. Mixing unqualified imports caused 13 app/test analyzer errors.
Decision: app and test hosts share labLocalizationDelegates, explicitly naming the extracted
library delegates and original Flutter delegates needed by dependencies. Keep generated L10n
output untouched. Require Dart >=3.13 / Flutter >=3.47 for material_ui ^1.9.0 and use Flutter
3.47.4 in CI, matching the IDE toolchain used for tests and the release build.
Consequence: both localization type families are available without ambiguous imports;
old Flutter 3.44 environments must select/upgrade to the compatible SDK before resolving.

## ADR-051 Pin report provenance and compare canonical records (P0 F13, 2026-11-03)
Context: aggregate reports omitted their trade/fill/decision records during Reproduce, and
JSON decoding through float64 could collapse distinct large integers or precise decimals.
Decision: provenance v1 in Spec captures binary SHA-256, available compiler-provided VCS
metadata, compiler/platform, complete dataset manifests and hashes, used instrument specs,
and evaluation/fill/accounting/research policy versions. Create owns these fields. A missing
commit remains unknown, distinct from a clean source checkout. Existing JSON export and
server badges expose the evidence without changing the wire or database schema.
Reproduce and Recalculate use recorded instrument filters; legacy replay keeps its explicit
unpinned fallback. Canonical trade/fill/decision comparison reuses the persistence projection
for main and holdout, including row sequence, with PostgreSQL UTC microsecond precision.
JSON uses exact rational number equality, never display rounding or float64. Reproduce also
checks duplicated spec/split/summary records. No transient simulator contract/golden changes.
Consequence: identical includes build/release/provenance, not just equal PnL; a different
binary can return false despite equal financial outputs. Comparison blocks different build,
instrument or policy contexts using a full context digest, displaying only a short key.
Old reports stay readable and immutable, cannot gain provenance retroactively, and show a
warning. Their old numbers are not rewritten. Numerical evaluation stays p0.3; training and
snapshot versions stay unchanged. Canonical reads add memory/IO, not a new F07 budget proof.
Keep a provenance-aware engine for pinned replay; old readers do not implement this guarantee.

## ADR-052 Serialize lifecycle decisions and bind their context (P0 F15, 2026-11-03)
Context: Library and learning had separate version/model writers. Stop retained the serving
model, concurrent mutations could mix a version and model, and rollback inferred its target
from mutable settings. Comparing IDs alone could not detect an intervening change and return.
Decision: migration 00007 adds monotonic lifecycle revisions and a unique active-version
index. A shared experiment lifecycle service locks the algorithm before versions/cycles,
checks the caller revision, validates model/recipe/algorithm identity and commits pair/audit/
cycle/revision changes together. Stop/fixed-strategy activation clears the model. Retired
versions cannot be revived. AddVersion uses the algorithm lock for numbering/deduplication;
registration alone does not advance the serving-pair revision. Reads use coherent snapshots.
Learning pins the champion revision before training and rejects approval after any lifecycle
change or with missing legacy revision evidence. Rollback requires the promotion revision
still to match, plus an explicit displayed algorithm ID. Proto mutation revisions are optional
only to preserve wire compatibility: presence is mandatory, so missing differs from zero.
Consequence: stale/missing tokens fail closed; client and engine must upgrade together, with
no old writers sharing the new protocol. Old recommendations remain readable/rejectable.
Migration rejects ambiguous legacy champions rather than silently repairing history. A down
migration loses revision history: retain a backup/compatible engine. Numerical contracts and
financial records do not change. F07 resource guarantees and full P0 release gates stay open.

## ADR-053 Cooperative training and conservative slot-time deadlines (P0 F07, 2026-11-03)
Context: a step-level context check could not stop sample preparation or an in-flight fit;
the old budget check ran only before candidates and omitted final fits from usage.
Decision: Fit requires context; sample/scaler/fit passes check cancellation in bounded row
chunks and between logistic iterations. Reject oversized inputs before new materialization:
1,000,000 samples/combined bars, 12 steps. Preserve arithmetic/order and artifact versions;
reference hashes verify completed fits. Feature helpers retain compatible background wrappers.
Use a conservative training-to-freeze deadline equal to registered slot time divided by
maximum slots, including waiting/IO. Parent cancellation and budget expiry remain distinct.
Retain summed active slot wall time as usage, now including final fits and cancelled work;
it is not an OS CPU measurement. Failed-cycle cleanup preserves serving state and history.
Consequence: waiting can exhaust the deadline before recorded active usage reaches the cap.
No hard preemption of allocation/GC or the feature-bounded linear solve is claimed. This
does not certify a process-wide byte/RSS or OS CPU limit; F07's remaining admission/load work
and P0 release gates stay open. No financial, dataset or training semantic version changes.

## ADR-054 Share conservative active-memory admission (P0 F07, 2026-11-03)
Context: input caps and CPU slots alone allowed concurrent report/search/training workspaces
to multiply. A cycle retains input bars between CPU-admitted stages, so waiting for memory
while holding slots could deadlock against that cycle's later training admission.
Decision: main constructs one configurable jobs.Memory pool (1024 MiB default, 16..65536).
Use checked range-based estimates before raw reconstruction: 1 MiB base + 1024 bytes/raw
minute + 8192 bytes/output candle times workers plus two retained runs. Reservations reject
atomically, never wait, and return an idempotent release. Apply at service boundaries through
report persistence/reproduction, search attempts and winner reports, learning through freeze
and forward, and chart/decision projection. Calculator projection deliberately retains an
additional outer reservation. Limit chart response expansion to eight indicators.
Consequence: resource pressure can fail a recorded attempt/cycle, with no partial report or
serving-pair change; forward polls remain retryable. Report/chart RPCs use ResourceExhausted.
Cached inputs are conservatively counted for each job, while cache retention has separate
caps. Large inputs may require smaller ranges or an explicitly larger configured budget.
Estimates do not enforce RSS/OS CPU, GC, archive decompression or outbound serialization;
those paths and actual load measurements remain F07 work. No financial/training semantics,
migration, wire change or new dependency is introduced. Full P0 remains open.

## ADR-055 Bound archive parsing and process daily fallbacks incrementally (2026-11-05)
Context: bounding compressed downloads/ranges did not bound inflated CSV rows/fields, and
daily fallback retained every downloaded ZIP before parsing even the first file.
Decision: share active admission with Importer (384 MiB workspace + 1024 bytes/raw minute),
and admit post-import snapshot reconstruction separately. Fetch/parse/persist daily files
sequentially. Keep the 64 MiB ZIP cap; reject inflated CSVs above 32 MiB, physical rows above
4096 bytes and files above 44,640 bars. Bound each numeric line before encoding/csv field
allocation and reuse its input buffer. Preserve ordinary quoted numeric CSV/blank-line/CRLF
interpretation; multiline numeric records are unsupported. Context propagates through reads,
decompression and rows; progress-send failure cancels remaining work.
Consequence: no truncated prefix is accepted as a parsed file. Earlier valid files remain
committed/resumable after a later failure, with idempotent re-import and unchanged snapshot
hashing. Resource errors reach the UI as ResourceExhausted. Large ranges may require shorter
imports or an explicitly larger machine budget. Single-fixture process counters provide a
local calibration only; mixed-load RSS/CPU/OS guarantees and P0 gates remain open. No new
dependency, migration, numerical contract or historical financial rewrite is introduced.

## ADR-056 Isolate live symbol recovery and bound market HTTP requests

Each live symbol owns its polling loop, committed cursor and failure interval. A failed
symbol retries with capped exponential backoff and jitter. Recovery records an outage for
the affected symbol after it reaches the provider again. Engine health retains the last
close and state per symbol. The existing sidebar still shows aggregate health.

Live and archive traffic use separate shared token buckets for their public hosts. Each
HTTP attempt has its own deadline, including body reads. Transport failures, 408 and 5xx
can retry up to twice with jitter. A 429 or 418 starts a host cooldown using Retry-After
or 30 seconds when it is absent. Archive 404 responses still select daily fallback.
Live polls are bounded to four pages and 30 seconds, then resume from committed progress.
Bars that arrive during recovery keep the actual receipt timestamp as their earliest
availability, subject to the configured ingest delay.

## ADR-057 Bound chart work to the displayed window

Indicator warm-up still uses the report's historical input and preserves the original
arithmetic order. Only visible values are materialized. Moving averages and bands skip
unneeded window reductions, and MACD advances its EMA states without hidden series.

Report charts read only chart inputs and fetch markers for the visible symbol and candle
range. Decision details use their primary key. Report chart admission counts raw history
for reconstruction and visible output bars for response work. This admits routine charts
under the shared pool while preserving the full simulation reservation for report runs.

## ADR-058 Reject unrepresentable simulator ledger entries

The simulator checks per-leg cash, balances, cumulative trade values and marked equity
before publishing a fill or a completed result. Protection prices report overflow
instead of silently dropping protection. The calculator rejects unrepresentable costs
or fee totals and returns no partial result. The API maps numeric overflow to OutOfRange.
Break-even fee is omitted if the ledger totals needed for it exceed the integer range.
Representable calculations retain the fixed-point scales, rounding and report contract.

## ADR-059 Tie search claims to the PostgreSQL lease session

Recovery, claiming and queue status writes use the advisory-lock session. If a claim
is in flight during shutdown, the server settles that write before releasing its lock.
Claims have their own five-second deadline so orderly shutdown can finish them. Startup
allows up to two seconds for the prior session to release its lock. The new scheduler
can recover attempts only after it owns the lease, and a live owner remains protected.
Attempt outcomes still use the existing claim token before changing a row.

## ADR-060 Train on observable causal round trips

New artifacts record `causal-round-trip/v2` and the per-side fee and slippage used
for labels. Entry follows the shared default next-open rule. Exit targets the
recipe horizon from entry and waits until the entry candle is observed. Require
complete, consecutive candles and discard a sample when the feature window is
unready at the decision or publication delay makes the fill ordering ambiguous.
Only a label with an observed exit enters a fit. Both champion and candidates use
the same assumptions during walk-forward and fresh final fits. A logistic output
estimates the positive-label class, and the simulator still judges policy outcomes.

The training version and costs participate in the artifact ID. Keep existing models,
reports and serving pointers intact. Previous cycles remain readable and may be
rejected. Forward and approval require a cycle using the current training contract.
The fill and evaluation versions are unchanged, and no migration is needed.

## ADR-061 Carry metric validity through report publication

The report list and strategy library project fixed-width values without validity
flags. Reject a new report before persistence when one of those required values
is invalid. Apply the same check to the calculator's amount-only waterfall.
Metrics that already carry a validity flag retain their reason. Numeric range
errors use OutOfRange. Report summaries omit the numeric fallback for an invalid
value, and the combined calculator cost is checked before formatting.

Learning comparisons require a valid champion return. A relative margin that
overflows int64 is still ordered exactly against a representable threshold. Its
explanation states the numeric range failure.

## ADR-062 Version rule strategies at the engine boundary

`rules/v1` describes one closed-bar stream per instrument with separate entry
and exit predicates and a fixed-point exposure. The JSON hash covers the ordered
tree and normalized field values. The engine compiles comparisons, crossings,
AND/OR, regime routing, and rolling values before the run. Validation bounds the
payload at 32 KiB, the predicate tree at 64 nodes and depth 8, and indicator periods
at 1,000 bars. A crossing also reads one previous bar.

Both predicates use observed history. With a declared base timeframe,
`bucket_close` reads the last UTC-aligned higher-timeframe bucket only when all
members are present and complete. Unknown values propagate through comparisons,
and AND/OR can resolve when a known child determines the outcome. Exit wins on
the same bar. Target transitions leave pending fills to the simulator's existing
latency and expiry policy. Saved definitions are immutable and their reports embed the executed rule.

Donchian operands use only preceding candle highs and lows. The RSI operand
uses Cutler RSI over a finite window of close changes and therefore differs
from the chart’s Wilder RSI. Regime selection evaluates one branch and keeps
the chosen exit and exposure owner pinned for the entire run.

## ADR-063 Record Paper execution, replay and annotations independently

The Paper account row serializes risk authorization and reservation. The accepted
receipt doubles as the local execution queue, and updates to the balance, position,
postings and event history commit in the same transaction. The worker can recover
pending work from its stored candle cursor after restart.

The journal reads execution events for fees and realized P&L. Replay reads the
recorded opportunity and rule, the hashed plan, the revalidation candle and one
execution event at a time. Older receipts can lack revalidation candle evidence.
Personal notes use separate append-only revisions so editing them leaves the
trade history and replay stable.

## ADR-064 Constrain the first assistant action to recorded evidence

The opportunity assistant gives a replaceable provider a fixed observation
payload. Its structured reply selects one of three evidence references. The API
resolves prices, timestamps and links from the verified market record. Prompt
inputs contain the engine's match category and OHLC, with strategy definitions,
workspace records and user text kept local.

The outbound-order guard permits the literal OpenAI inference POST in the
adapter and continues to scan that file for order endpoints and signed requests.
The adapter refuses redirects. A planted order request in the same file fails
the guard.

PostgreSQL serializes admission, reserves one UTC daily request before calling
the provider, and reuses successes by opportunity, snapshot, model and prompt.
Failed and interrupted attempts count against the cap. Provider-reported token
counts and elapsed time are recorded when they are available. This controls
request volume. Monetary attribution will require pinned price metadata.

Report review extends the same budget and audit history with ordered report IDs
and an evidence digest. The model sees only approved OOS metrics. The comparison
engine's blocking assumptions take precedence, and the API returns those values
without inference when they differ. The database refuses a downgrade to migration
21 while research assistant audit rows exist.

## ADR-065 Validate natural-language rule drafts before review

Drafting sends a bounded description to the pinned provider. Its structured
reply carries a candidate AST or allowlisted clarification codes. The engine
compiles the candidate through the same `rules/v1` validator as Library Save.
It also checks the stated numeric literals, candle intervals and capital share.
Those checks establish that the inputs were mentioned. Reviewing the proposed
entry and exit still requires the user in the existing rule editor.

Draft attempts share the assistant quota and record a description digest,
status, usage and latency. PostgreSQL deduplicates concurrent submissions of
the same text. The description and generated AST are transient. Only the regular
explicit save stores the edited definition as a strategy version.

## ADR-066 Register the first prospective Shadow comparison

One active deployment pins a USDT spot symbol, a saved hourly rule and its
report. The simulator configuration, instrument specification, engine build,
model and prompt are stored before the next full UTC hour. The window spans
seven days. Both tracks use the causal hourly simulator with separate capital
and the same fees, latency and slippage. Each captured candle has a common
decision cutoff two minutes after close. A gap ends the observed prefix.

The baseline uses the validated rule. The filtered track evaluates the same
entry plus a bounded model gate from the recorded candle. Declined, unavailable
or late gates suppress only that entry. Both tracks keep rule exits and continue
with their own simulation state. A committed gate claim is expired after its
deadline if the engine restarts. Candle revisions arriving after capture stay
outside the comparison. Assistant token usage shares the existing quota and is
reported separately from simulated execution costs.

## ADR-067 Freeze user intervention and report Shadow differences

An optional user track is registered with the deployment. Its only intervention
is an allow or skip decision for a recorded entry signal before the common
cutoff. The first decision is immutable and an identical retry recovers its
receipt. Signals without a decision default to skip. The user track keeps the
same execution assumptions and rule exits as both other tracks.

Attribution compares observed-prefix metrics and sets of emitted entry decisions
against baseline, keyed by the signal candle. A decision and its simulated fill
are separate evidence. Operator-provided token rates are immutable per deployment
and are applied to observed usage outside the simulated trading metrics.

## ADR-068 Compose Daily Review from recorded workspace data

Daily Review uses the engine's UTC day and one read-only database snapshot.
It reads reconciled Paper positions, checks open opportunities against committed
feed candles, and links to the active or most recent Shadow run. Concentration
is each symbol's share of the total marked value of open Paper positions. A
missing mark suppresses the concentration calculation. Data-quality events come
from issues detected today for watched symbols, open positions, or the selected
Shadow run.

The in-app reminder is opt-in. PostgreSQL stores the setting and the last
acknowledged UTC day. Opening the review leaves it unread until explicitly
marked. Duplicate acknowledgements of the same day are idempotent. An open page
from the previous day cannot mark the new day as reviewed.


## ADR-069 Use immutable signal levels for assistant Paper preview

The model continues to select an explanation from recorded evidence. The Go
engine verifies the snapshot and offers its low and high as Paper levels when
they bracket the recorded close and match the symbol's price increments.
Preview derives those prices on the server, records the source in the hashed
plan, and applies the usual live-price, account and cost gates. The normal
Paper review still requires separate explicit confirmation.
## ADR-070 Separate linear perpetual scenarios from spot execution

The P5 calculator uses a separate request and fixed-point calculation for
USDT-settled perpetuals. User-supplied fills give it a stable contract across
venue data revisions. The response exposes funding, margin and account return
separately. The historical data and Paper slices use Binance USDⓈ-M isolated
one-way contracts. Venue tier snapshots and a versioned liquidation policy are
prerequisites for liquidation-aware results and Paper activation.

## ADR-071 Publish perpetual coverage as an immutable UTC month

The BTCUSDT USDⓈ-M archives publish under a source-qualified product identity in
dedicated tables. One transaction stores both aligned minute series and the
funding-rate observations. The version identity includes the three source
checksums and close availability delay. The Data catalog selects the latest
version for a month. Its chart uses each UTC day's final minute, while storage
retains all verified minutes.

Scheduled archive rates describe rate coverage. Historical replay requires
separate settlement-price evidence and an effective-dated tier schedule.

## ADR-072 Bind funding settlement evidence to its archive version

Verification reads Binance's public USD-M Funding Rate History for one
archived month. It requires matching UTC funding slots and rates with a
positive settlement mark for every slot. Matching uses the same one-second
tolerance as archive validation. The stored settlement timestamp comes from
the history response. The archive identity and response digest pin a separate
immutable snapshot so failed checks and later archive corrections cannot
change the provenance of an earlier verification.

## ADR-073 Pin a bounded historical maintenance schedule

The January 2024 BTCUSDT schedule uses the post-change table in the
[January notice](https://www.binance.com/en/support/announcement/detail/d75c5ca94f704e96a6a4e55ffddfd65d),
cross-checked against the pre-change table in the
[May notice](https://www.binance.com/en/support/announcement/detail/aa735cd2d8bd4e7bb092179cf086e486).
The compiled catalog carries the two source references and a content
revision. Its supported interval is the bounded UTC reconstruction
`[2024-01-01, 2024-02-01)`. The schedule is for
positions opened in that interval because the notices preserved the terms
of positions opened before each update.

The engine derives maintenance deductions at the tier boundaries using the
[Binance maintenance formula](https://www.binance.com/en-AU/support/faq/detail/b3c689c1f50a44cabb3a84e663b81d93).
Archives outside the reviewed interval do not get a tier schedule from this
catalog. Retain previous content revisions when adding historical windows.

## ADR-074 Version the isolated Mark liquidation check

The optional BTCUSDT Mark scenario selects the January 2024 margin revision
using the opening UTC date. One isolated position reserves initial margin
and debits the entry fee from free cash. The signed cash flow already
allocated to that position's isolated wallet changes its collateral.
The existing exit P&L scenario retains its separately supplied Funding.

The `binance-usdm-isolated-mark/v1` policy compares exact isolated equity
against maintenance at the Mark-derived tier. It triggers at equality and
reports the first breached price on the adverse side at quote scale 8,
within the schedule's notional coverage. The result is a trigger estimate.
Execution, liquidation fees and a sequence of market events require a replay
or execution policy of their own.

## ADR-075 Minute replay for one isolated perpetual position

Replay uses an immutable Last/Mark archive and complete Funding evidence
for that revision. A reviewed tier schedule supplies the fill-date margin
rules. Opening and planned reduce-only fills use Last open. At each minute
open, Mark liquidation precedes a stop gap, which precedes a scheduled
reduction. Funding uses the source time and settlement Mark. The position
must already exist at settlement, and a reduction at the minute open changes
the quantity before that minute's Funding.

Within the minute, an adverse Mark excursion wins if both liquidation
and stop are touched. The model uses Last at the stop price for a continuous
Last-triggered stop, Last open for gaps and adverse Last for other Mark-triggered
exits. Intraminute exits without source timestamps are recorded at minute end.
An uncovered close loss is recorded separately from free cash. The model
produces a minute-based estimate because tick order, liquidity and venue
liquidation execution are outside archive evidence.

## ADR-076 Loss and liquidation buffer for perpetual replay sizing

The hypothetical loss uses the user-specified adverse Last fill and both
fees. A Mark stop and a separate adverse Mark buffer control liquidation
distance. Use exact initial collateral in the buffer comparison to avoid
accepting an oversized position through rounding. Actual replay cash flows
use rounded margin, historical Funding and modeled fill prices.
