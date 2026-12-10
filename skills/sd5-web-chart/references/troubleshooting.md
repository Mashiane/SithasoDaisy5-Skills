# Chart Troubleshooting

Check in this order:

1. `UsesWebCharts` loaded before initialization.
2. Parent exists before `AddComponent`.
3. Chart has a nonzero width and height.
4. Dataset, labels, and update lifecycle are complete.
5. Browser console has no framework or asset errors.
6. Resize and mobile viewport render the canvas.

Do not work around an invalid API by emitting raw JavaScript Chart.js calls.
