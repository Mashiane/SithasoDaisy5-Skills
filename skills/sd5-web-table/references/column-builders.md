# Column Builders & Computed Callbacks (`SDUI5Table`)

Patterns verified against `SDUI5Table.bas`, `C:\b4j\workspace\AddressBookPocketBase\B4J` (`pgCategories.bas`, `pgProvinces.bas`, `pgContacts.bas`), and `C:\SDBMA_1001\B4J\LMA_MOBILE\LMAMOBILE\B4J` (`pgDocuments.bas`).

## 1. Common Column Builders

| Use case | Method & verified example |
|---|---|
| Plain text column | `tbl.AddColumn("name", "Name")` |
| Color swatch + text subtitle | `tbl.AddColumnColor("color", "Name", "name")` |
| Initials avatar + auto-color | `tbl.AddColumnAvatarPlaceholder("abbreviation", "", "40px", App.MASK_CIRCLE, "")`, `tbl.SetColumnAvatarColor("abbreviation", True)`, `tbl.SetColumnTextSize("abbreviation", "lg")` |
| Stacked primary + secondary text | `tbl.AddColumnTitleSubTitle("fullname", "Full Name", "mobile")` |
| Clickable email link | `tbl.AddColumnEmail("emailaddress", "Email Address", "emailaddress", App.COLOR_INFO)` |
| Status badge + dynamic color | `tbl.AddColumnBadge("status", "Status", "primary")` + `tbl.SetColumnComputeColor("status", "ComputeStatusColor")` |
| Avatar + title + subtitle | `tbl.AddColumnAvatarTitleSubTitle("icon", "Document", "2rem", "docdescription", "docdoctype", app.MASK_CIRCLE)` |
| Custom row action icon | `tbl.AddColumnAction("view", "View", "./assets/eye-solid.svg", "#00ff00", "#000000")` |
| Hide initially (chooser toggle) | `tbl.SetColumnHidden("telephone")` |

> Always call `tbl.AddDesignerColums` (adds Edit/Delete/Clone/Upload/Download/Menu/Expand buttons per `Has*` flags), then `tbl.UpdateColumnVisibility`, then `tbl.MoveBackButton` after adding all columns.

## 2. Computed Value & Color Callbacks

Computed callbacks fire per rendered row; decorate them with `'ignore` to suppress dead-code warnings:

```b4x
' Register callbacks during table build:
tblContacts.SetColumnComputeValue("abbreviation", "ComputeValueAbbreviation")
tblContacts.SetColumnComputeValue("category", "ComputeValueCategory")

Private Sub ComputeValueAbbreviation(item As Map) As Object   'ignore
    Dim sabbreviation As String = item.Get("fullname")
    Return sabbreviation
End Sub

Private Sub ComputeValueCategory(item As Map) As String       'ignore
    Dim scategory As String = item.Get("category")
    Return CategoriesObject.GetDefault(scategory, "")
End Sub

' Dynamic color callback for SetColumnComputeColor:
Private Sub ComputeStatusColor(item As Map) As String         'ignore
    Dim status As String = item.GetDefault("status", "")
    Select Case status
        Case "Completed", "Active", "Paid"
            Return "success"
        Case "Pending", "Processing"
            Return "warning"
        Case "Failed", "Cancelled", "Overdue"
            Return "error"
        Case Else
            Return "neutral"
    End Select
End Sub
```

Make sure lookup maps (`CategoriesObject`, `ProvincesObject`) are populated before `BANano.Await(tbl.SetItemsPaginate(db.result))`.
