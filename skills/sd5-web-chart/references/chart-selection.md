# Chart Selection Framework

Choose a chart to answer the viewer's analytical question, not for visual novelty. Match the data's semantic shape first.

| Analytical question | Preferred chart family | BANano demo examples |
|---|---|---|
| How does a measure change over ordered periods? | `CHART_LINE` | 001, 040, 044, 048 |
| How does a trend's magnitude fill an area? | `CHART_LINE` + `DrawFilledEnabled = True` | 002, 049, 050 |
| Compare values across categories | `CHART_COLUMN` | 003, 015, 021 |
| Compare category values with long labels | `CHART_BAR` (horizontal) | 004, 017 |
| Show part-to-whole composition | `CHART_PIE` (`IsDonut` True/False) | 005, 006, 121, 122 |
| Show radial category magnitude | `CHART_POLAR_AREA` | 012, 013 |
| Show progress or a bounded single metric | `CHART_PIE` half-donut or `CHART_RADIAL` | 014, 109–119 |
| Show relationships between numeric variables | `CHART_SCATTER` | 007, 023, 042 |
| Encode a third magnitude in point size | `CHART_BUBBLE` | 008, 063 |
| Compare multiple dimensions for entities | `CHART_RADAR` | 009, 061, 127 |
| Show OHLC financial price movement | `CHART_CANDLE` | 010, 060, 126 |
| Combine measures with different encodings | `CHART_COMBO` | 011, 062, 124 |
| Compare composition across categories | `CHART_COLUMN` / `CHART_BAR` + `Stacked = True` | 016–020 |

## Five Questions Before Implementation

1. Is X a category, ordered time, or numeric coordinate?
2. Is the task comparison, trend, composition, distribution, relationship, progress, or OHLC?
3. How many series exist, and do they share units and scale?
4. Are negative values meaningful? Are values bounded (for example `0`–`100`)?
5. Does the chart need selection events, zoom/pan, live streaming, animation, or multi-card dashboard alignment?

## Avoid Misleading Choices

- Do not use pie/donut for many categories or close comparisons where precise ranking matters.
- Do not use stacked charts when viewers must compare non-baseline segment values precisely across categories.
- Do not use a dual Y-axis (`ShowRightAxis = True`) merely to make unrelated scales overlap; justify and label both units.
- Do not use radar for precise numeric reading; reserve it for multivariate profiles with comparable scales.
- Do not connect unordered categories with a line chart.
- Do not turn numeric scatter X coordinates into category labels unless the analytical meaning is categorical.
- When showing distribution or uncertainty (binned counts in `CHART_COLUMN`, min/max/quartiles in `CHART_CANDLE`, or precomputed bounds in `CHART_COMBO`), state whether intervals show data spread (SD/range) or uncertainty (SE/CI) and disclose sample size `n`.

Once a family is chosen, inspect its recipe in [dataset-api-cookbook.md](dataset-api-cookbook.md) or the matching module in [example-index.md](example-index.md).
