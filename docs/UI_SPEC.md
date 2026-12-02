# UI Spec — design to Flutter

P0 F08 (2026-11-02): research execution pickers require affirmative GetOverview
research_capabilities. Unsupported pairs stay available in Data and Chart; the legacy
Builder prototype's executable ETHBTC sample is superseded by this capability rule.
Show the server reason beside the picker; missing permission or errors grant no selection.
Report/experiment drafts are revalidated, and Learning settings offer only permitted symbols.
Existing figures remain viewable; unsupported reproduction/recalculation returns a clear error.

The design lives in `design/screens/*.dc.html` (exported from the canvas "Trading Research
Platform UI"). These files need the canvas runtime to render, so view them on the canvas;
in the repo they are read as source: markup gives structure, copy and inline styles, and
the `renderVals()` script holds the sample data and interaction logic (tabs, steps, toggles,
calculator math). Screenshots of each artboard go in `design/png/<Screen>.png` so the
visual reference is also available offline.

Rules for implementing from the design:
- The HTML is a **visual and behavioral reference**, not code to port. Rebuild each screen
  from the shared widgets below.
- Colors, spacing, radii, fonts come only from `app/lib/core/theme/tokens.dart`
  (mirrors `design/tokens.json`).
- All numbers in the design are **sample data**. Real values come from the engine API.
  The calculator's JavaScript math is a prototype: production math is `PnlService` in Go.
- Persian copy in the design is the starting copy; keep it in `app/lib/l10n/fa.arb`.

## 1. Shell

| Element | Design source | Flutter |
|---|---|---|
| App layout | every screen: workspace header + `main` | `AppShell` docks navigation at ≥1200 px and uses an RTL drawer at smaller widths. The environment label stays visible above the current route. |
| Sidebar | `Sidebar.dc.html` | `AppSidebar` groups released routes under Research, Learning, Review and Control. The status block reads `HealthService.Watch`. |
| Page header | `h1` + subtitle + action buttons | `PageHeader(title, subtitle, actions)`; actions wrap on narrow widths. |

Direction: `Directionality(textDirection: TextDirection.rtl)` at the root. Wrap every number,
symbol, hash and chart in `Directionality(ltr)` via the `Num` widget.

## 2. Shared widgets (build these first, in `app/lib/core/widgets/`)

| Widget | Seen in | Props / behavior |
|---|---|---|
| `Num` | everywhere | `value` (decimal string), `unit`, `signed`, `tone` (auto: positive/negative/neutral). Always shows +/− when `signed`. Mono, tabular figures, LTR. |
| `SectionCard` | all panels | `title`, optional `trailing`, `child`; surface bg, 1 px border, radius lg, padding 16–18. Variant `tone` for verdict border (positive/negative). |
| `StatCard` | Home, Queue, Calculator | `label`, `value` (Num), `sub`, optional progress bar (`fraction`, `tone`). |
| `VerdictCard` | Calculator, Report | `verdict` text + tone, `sentence` (plain-language summary from engine). |
| `WaterfallBars` | Calculator, Report | rows of (label, amount); bar width ∝ \|amount\| / max; gross positive, costs negative, net accent. |
| `ChoiceChip` group | Library, Builder, Queue, Chart | single or multi select; selected = accentSoftBg + accent border + bold; min 44 px. |
| `StepNav` | Builder | steps with number/✓ dot, current highlighted, clickable to go back. |
| `MetricRow` | Report, Learning | label + `?` help button (tooltip = metric definition from engine) + Num. |
| `DataTableBox` | Home, Queue, Report, Data… | horizontal scroll when narrow; header muted; row divider; **server-side pagination**; status cell colored + text. |
| `StatusDot` / `StatusText` | Home cycle steps, Queue | status enum → color + label (never color alone). |
| `GateItem` | Learning | status pill (قبول / رد / در انتظار) + text. |
| `WarningBanner` | Builder, Compare, Report badges | warningBg + warningBorder + warningText. |
| `FieldWithHelp` | Builder, Calculator, Settings | label, unit, input, helper text below; numeric inputs LTR. |
| `EquityChart` | Report, Compare, Calculator | lightweight custom painter (not KLineChart); shaded in-sample / OOS / holdout regions; series distinguished by color **and** dash. |
| `Heatmap` | Report | grid of signed values; selected cell outlined. |
| `CandleChart` | Chart | KLineChart adapter via `HtmlElementView` (see M0 spike); markers clickable → decision panel. |

## 3. Screens

States every screen must handle: **loading** (skeleton of the same layout), **empty**
(one sentence + the next action button), **error** (what failed + retry), **stale** (engine
unreachable: banner, last data kept visible).

| Route | Design file | API | Notes |
|---|---|---|---|
| `/` Home | `Main.dc.html` | Health, Learning (last cycle), Experiment (recent), Data (alerts) | Cycle steps as a horizontal grid; recent runs table links to report. Empty: “هنوز آزمایشی ندارید” + “آزمایش تازه”. |
| `/library` | `Library.dc.html` | Library | Family filter chips; card select → detail panel (recipe, versions). Active versions show a lock note. |
| `/experiments/new` | `Builder.dc.html` | Library, Data, Experiment | 6-step wizard; template on step 0 jumps to step 1; summary aside always visible; “Advanced” collapsed by default; run count and ETA from `Experiment.Estimate`. Draft auto-saved locally. |
| `/experiments/:id/queue` | `Queue.dc.html` | Experiment (stream progress, list attempts) | Stacked progress bar (done/failed/cancelled); tabs filter attempts server-side; pause/cancel confirm dialog. |
| `/reports/:id` | `Report.dc.html` | Report, Pnl | Order: badges → plain summary + waterfall → equity → metric groups → folds + stress → sensitivity. Holdout section hidden behind an explicit “show” action that logs a view. |
| `/compare` | `Compare.dc.html` | Report.Compare | Assumption diff table first; mismatches highlighted with warning banner; then chart and metrics. |
| `/pnl` | `Calculator.dc.html` | Pnl, Fx | Recorded run, spot trade and linear USDT perpetual scenario. Inputs debounce 300 ms → `PnlService`. Perpetual displays initial margin and net returns on margin and account equity separately. |
| `/learning` | `Learning.dc.html` | Learning | Approve button disabled until every gate passes; approve and rollback require a confirm dialog that restates what changes. |
| `/chart` | `Chart.dc.html` | Chart | Chart area LTR inside RTL page; selected marker drives the decision panel. Replay button disabled (later phase). |
| `/data` | `Data.dc.html` | Data | Coverage timeline LTR; import form validates range and shows the resulting dataset version on success. |
| `/settings` | `Settings.dc.html` | Settings, Fx | Rate entry: date defaults to today; saving shows how many reports reference each rate; past rates are read-only. |

## 4. Responsive

| Width | Behavior |
|---|---|
| ≥ 1200 | Sidebar fixed; two-column screens side by side (form + summary, table + panel). |
| 600–1199 | Navigation uses a drawer, leaving the full width available for content. Secondary columns wrap below primary. |
| < 600 | Navigation uses a drawer. Columns stack, tables scroll horizontally, and stat grids become 2 columns. Building experiments is desktop-first. |

## 5. Accessibility

- Every interactive element is a real button/link/field with a semantic label; icon-only
  buttons have tooltips and `Semantics(label:)`.
- Filled and outlined actions use standard visual density to preserve the 44 px minimum.
  The report action was verified in Chrome at 390 px and 200% text size.
- Tab order follows visual RTL order: header actions → filters → content → panel.
- Contrast ≥ 4.5:1 for text (tokens already satisfy this on surface colors).
- Status always has text, not only color; P&L always has a sign.

## P0 browser acceptance

Serve the release Flutter Web build from the engine in a disposable workspace with a
BTCUSDT report. Use viewport widths of 390, 768, 1,024 and 1,440 px in Chrome and Firefox.

| Step | Expected result |
|---|---|
| Open the report's chart and move the pointer across candles | Visible candles and details update together in UTC at each width |
| Tab through the chart controls | Focus reaches the labeled report selector, pair and indicator choices |
| Zoom into an earlier candle range and toggle an indicator | The new overlay loads with the same candle range and decision selection |
| Scroll the report table horizontally at 390 px | More columns appear and each title stays under its heading |
| Set browser text to 200% and open Reports at 390 px | The primary action fits and retains a 44 px target |
| Search for a missing symbol, then BTCUSDT, and run a new report | Empty search has feedback, the dataset can be selected and the result opens |
| Open the holdout confirmation and press Escape | The dialog closes with no new holdout view |
| Interrupt the health stream, then restore it | The stale banner appears, keeps the open report visible and clears after reconnect |
| Delay an older calculator response while submitting a newer edit | The latest result remains visible |

## 6. Verifying the build matches the design

1. Widget golden tests (`matchesGoldenFile`) for each shared widget in default, selected,
   disabled, loading, and error states, at 1440 and 390 widths.
2. For each screen, a golden test with fake API data equal to the design's sample data.
   Compare the golden PNG side by side with `design/png/<Screen>.png`.
3. A design change goes: edit canvas → re-export the changed `.dc.html` into
   `design/screens/` → commit → ask Claude Code to update the matching screen and its
   golden.


## P0 UI checkpoint (2026-11-01)
Calculator helpers are class-based widgets. Layout uses available constraints; the dark
semantic tokens, Vazirmatn/JetBrains Mono, RTL form/LTR numbers and reduced-motion rules
are reused. UI/UX Pro Max's Flutter guidance was applied to async states and responsive
layout; landing-page suggestions and unrelated font/color replacements were not adopted.

Editing immediately cancels and invalidates the previous calculation, before the 300 ms
debounce. Run, trade, report-switch, rate-switch, retry and reset requests publish only if
their generation is current and the screen is mounted. Loading has a labeled progress bar;
invalid input has explanatory copy; prior figures are cleared instead of appearing fresh.
Shared dataset pickers refresh after successful or partial imports and retrieve further
server pages beyond the first 200. Search-backed pickers for large catalogs remain pending.
Stop/take markers use the individual fill's reference price, including partial exits.
Legacy reports show a server-provided warning without changing persisted results.

P0 additions have controller/provider unit tests; no new widget tests were added. Existing
widget tests remain runnable. Browser interop, focus, text-scaling and multi-width visual
review are separate release-gate evidence; a 390 px smoke test does not replace them.

## P0 FIX-04 metric and evidence presentation (2026-11-02)

- Current reports separately label period PnL and opening-cohort lifetime PnL, with server
  definitions explaining that later exits may change only the latter. Both use existing
  metric components, invalid-value behavior and RTL/LTR financial formatting.
- Legacy reports keep their persisted values and legacy warning; the generic net-PnL help
  distinguishes historical cohort semantics from the current period metric.
- Learning progress shows covered forward days and names symbols with incomplete data.
  The existing freeze timestamp now represents actual freeze, after model persistence.
- Old recommendations disable approval and explain that a new cycle is required; rejection
  remains available. This does not introduce a live/Paper execution flow.

## P0 FIX-05 durable research states (2026-11-02)

- Existing cancel/error/progress components consume the same API contract. Cancelling an
  experiment durably marks all unfinished attempts cancelled even if a worker misses its
  notification; an obsolete result cannot reappear as a completed current attempt.
- New cancellations record a finish timestamp; retry runs remain in the existing attempt
  registry. Terminal learning-cycle candidate counts reflect actual generated records.
- Snapshot-format metadata remains a backend concern; existing dataset pickers keep their
  version IDs and counts. No new screen, widget test or visual acceptance claim is added.
