# Chapter 10: Enterprise Data Tables, Bulk Selection & Exports (ch10-tables-and-exports.md)
## SithasoDaisy5 Web Application Layout Blueprint

This blueprint covers production `SDUI5Table` grids with toolbar export buttons, preloaded foreign-key `Select` lookups, footer aggregations, and bulk actions (see [sd5-web-table](../../sd5-web-table/SKILL.md) and [SDUI5Table](../components/SDUI5Table.md)).

---

## 1. Export Toolbar, Preloaded Lookups & Required Closing Sequence

Always run `AddDesignerColums` (exact framework spelling), `UpdateColumnVisibility`, and `MoveBackButton` after defining columns, and preload every `SetColumnOptions(colName, map)` map before calling `SetItemsPaginate`:

```b4j
Sub BuildDirectoryGrid(ParentCol As SDUI5Column, RolesMap As Map, Rows As List)
    Dim tbl As SDUI5Table
    tbl.Initialize(Me, "tblUsers", "tblUsers")
    tbl.ParentID = ParentCol.ID
    tbl.Title = "Team Directory"
    tbl.IsZebra = True
    tbl.Pagination = True
    tbl.ItemsPerPage = "10"
    tbl.HasSearch = True
    tbl.SelectAll = True
    tbl.HasDeleteAll = True
    tbl.HasExportMenu = True
    tbl.HasExportToCsv = True
    tbl.HasExportToXls = True
    tbl.HasExportToPdf = True
    tbl.ExcelTitle = "Team Directory Export"
    tbl.PdfTheme = "grid"
    BANano.Await(tbl.AddComponent)

    tbl.AddColumn("fullname", "Full Name")
    tbl.AddColumnSelect("role_id", "Role", False, True, CreateMap())
    tbl.AddColumnBadge("status", "Status", App.COLOR_SUCCESS)
    tbl.AddColumnMoney("salary", "Salary")
    tbl.AddDesignerColums
    tbl.UpdateColumnVisibility
    tbl.MoveBackButton

    tbl.SetColumnOptions("role_id", RolesMap)
    BANano.Await(tbl.SetItemsPaginate(Rows))

    Dim summary As Map = tbl.SetFooterTotalSumCountColumns(tbl.Originals, Array("salary"))
    tbl.SetFooterColumn(tbl.FirstColumnName, $"Total (${summary.Get("rowcount")})"$)
End Sub
```

## 2. Bulk Selection & Programmatic CSV Export

Track selected IDs via `GetAllChecked` before enabling bulk delete toolbars, and trigger client-side delimited export via `ExportToCSV` when custom post-filtered exports are required (`NEG-022`: always bind grids through `SetItemsPaginate`, never unpaginated `SetItems` on large datasets).

```b4j
Sub RefreshBulkState(tbl As SDUI5Table)
    Dim checked As List = tbl.GetAllChecked
    tbl.SetToolbarButtonBadge("deleteall", checked.Size)
    tbl.SetToolbarButtonEnable("deleteall", checked.Size > 0)
End Sub
```
