# Professional Chart Review (`SDUI5WebChart`)

Use this checklist when a web chart or dashboard must look production-ready, not merely compile and draw. Pair with [chart-craft-and-anti-slop.md](chart-craft-and-anti-slop.md) for the Creative Brief and bounded triage.

## Start with a Chart Brief

Record before styling:
- The single question the viewer should answer.
- Primary takeaway supported by the actual data.
- Target viewports (desktop, tablet, mobile browser).
- Whether data is live, historical, sampled, or illustrative (label sample data explicitly).
- Chart family, measures, units, domain/baseline, and annotations.

## Visual Hierarchy

Design the chart card in this order:
1. **Context:** Concise title stating what is measured and its period/scope (either `SDUI5Card.Title` OR `Chart.Title` + `Chart.ShowTitle = True`, never both).
2. **Interpretation:** Short subtitle (`Chart.Subtitle` + `Chart.ShowSubtitle = True`) or `BadgeText` only when it adds unit, comparison, or status context.
3. **Evidence:** Plot area large enough to read (`Height = "360px"`–`"480px"`), honest baseline, restrained grid.
4. **Decoding:** Compact legend (`LegendPosition = "bottom"` or `"top"`) when multiple series exist; hide legend for single-series charts (`LEGEND_HIDE`).
5. **Qualification:** Source/scope note or empty/error recovery UI when relevant.

## Visual System & Accessibility

- Align chart colors (`Palette`, `GridColor`, `BackgroundColor`, `TitleColor`) with the host DaisyUI surface rather than mixing jarring themes.
- Ensure color is never the sole carrier of meaning: keep clear labels, units (`AxisPrefix`/`AxisSuffix`), or markers (`PillMarkerEnabled`, `ValueSelected`).
- Remove unnecessary chrome: heavy borders, dense vertical grids, redundant `XTitle` when category names are self-explanatory, crowded `DrawValues = True` on dense series.
- On multi-chart dashboards, place **3–5 headline KPI cards** above primary trend charts and detailed breakdowns below; share explicit `AxisMinimum`/`AxisMaximum`, `Decimals`, and `Palette` roles across comparable panels.

## Verify Analytical Reading

- Quantitative bar/column comparisons start at zero (`AxisMinimum = 0`) unless explicitly justified.
- Bounded `0`–`100` gauges (`CHART_RADIAL`) state target and denominator in `CenterText` / `CenterSubtext` or `Subtitle`.
- Long category labels use horizontal bars (`CHART_BAR`) or rotated/sparse ticks rather than overlapping text.
- Dual Y-axes (`ShowRightAxis = True`) label both units clearly and avoid implying false visual correlation.

## Browser Screenshot Acceptance Pass

Inspect rendered desktop (`1440x900`) and mobile (`390x844`) captures:
- Title, subtitle, badge, and primary takeaway are unclipped and readable.
- Canvas fills its `SDUI5Card` cleanly with zero horizontal scrollbar (`scrollWidth <= clientWidth`).
- Axis ticks, category labels, data labels, and legend entries do not collide or wrap awkwardly.
- Console has zero JS errors and zero failed `./assets/*` requests.
