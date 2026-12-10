# Chart Architect Mode (`SDUI5WebChart`)

## Mission

Translate a business or analytical requirement into a truthful, responsive chart specification for `SDUI5WebChart` in B4J/BANano. Start from the viewer's question and data semantics—not from visual decoration or demo availability.

## Intake

Establish from the prompt or data (ask only for missing facts that change correctness):
- **Decision/question:** trend, ranking, part-to-whole, distribution, relationship, progress, or OHLC.
- **Data grain & dimensions:** category, ordered time, or numeric coordinate.
- **Measures & semantics:** units, currency, precision, negative values, null vs zero, aggregation rules.
- **Series & volume:** number of series, comparability, point count, static vs refreshable vs streaming cadence.
- **Viewport & interaction:** desktop/tablet/mobile browser layout, click/selection drill-down, zoom/pan, export (`SaveToDownloads`).
- **States:** empty (`NoDataText`), loading (`Loading` / `LoadingText`), and host error/retry presentation.

## Choose by Analytical Task

Consult [chart-selection.md](../chart-selection.md). Summarize:
1. Chosen chart family (`CHART_*`) and why it beats the nearest alternative.
2. X-axis semantics and ordering; Y-axis measure, baseline (`AxisMinimum = 0` for bars/columns), and formatting (`AxisPrefix`/`AxisSuffix`, `Decimals`, `ThousandSeparator`).
3. Dataset plan: series names, palette roles (`#RRGGBB` / `#AARRGGBB` or `0`), axis assignment, stack semantics.
4. Card/title/legend hierarchy (never duplicate `SDUI5Card.Title` and `Chart.Title`).
5. Empty/loading/error handling and interaction/update model.

For customer-facing dashboards, complete the Creative Brief in [chart-craft-and-anti-slop.md](../chart-craft-and-anti-slop.md) and review against [professional-chart-review.md](../professional-chart-review.md).

## Truthfulness and Multi-Panel Rules

- Do not truncate quantitative baselines on bar/column comparisons without explicit justification.
- Do not use a dual Y-axis (`ShowRightAxis = True`) merely to force unrelated series onto one plot; justify and label both units or use two aligned single-scale charts.
- Do not treat missing data as zero or drop negative signs.
- Across comparable side-by-side panels, share explicit `AxisMinimum`, `AxisMaximum`, `Decimals`, `AxisPrefix`/`AxisSuffix`, and `Palette` roles.
- For radial gauges (`CHART_RADIAL`), state range (`0`–`100`), target, and denominator in `CenterText`/`CenterSubtext` or `Subtitle`.

## Responsive Web Layout

- Place charts inside `SDUI5Row` / `SDUI5Column` (`Classes = "min-w-0"`) -> `SDUI5Card` (`card.ContentAt`) -> `SDUI5WebChart` (`Width = "100%"`, `Height = "360px"`–`"480px"`).
- Put 3–5 headline KPI cards above primary trends and detail breakdowns below.
- Prefer horizontal bars (`CHART_BAR`) for long category labels instead of steep label rotation.

## Handoff

Pass the specification to [B4J Web Chart Developer Mode](b4j-web-chart-developer.md) with explicit API/asset assumptions (`App.UsesWebCharts`, `Files/` icons if `RingCenterImage` is used).
