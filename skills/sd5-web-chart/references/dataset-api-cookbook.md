# Dataset API Cookbook

Configure chart data through the framework DataSet API:

```b4x
chart.BeginUpdate
Dim ds As Int = chart.AddDataSet("Series", 0)
chart.AddLabels(Array("A", "B", "C"))
chart.AddValues(ds, Array(10, 20, 15))
chart.EndUpdate
```

Use typed entry methods for scatter, bubble, candlestick, and stack data. Verify method signatures before use.
