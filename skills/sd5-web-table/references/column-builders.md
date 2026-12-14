# Column Builders, Row Highlighting & Computed Callbacks (`SDUI5Table`)

Patterns verified against `SDUI5Table.bas`, `C:\b4j\workspace\AddressBookPocketBase\B4J` (`pgCategories.bas`, `pgProvinces.bas`, `pgContacts.bas`), `C:\SDBMA_1001\B4J\LMA_MOBILE\LMAMOBILE\B4J` (`pgDocuments.bas`), and `C:\SDBMA_1001\B4J\BMA_DESKTOP` (`pgbeneficiary.bas`, `pgbeneficiarydetails.bas` — using verified `SDUI5Table` v5 signatures).

## 1. Display, Media & Action Column Builders

| Use case | Method & verified example |
|---|---|
| Plain text column | `tbl.AddColumn("name", "Name")` |
| Color swatch + text subtitle | `tbl.AddColumnColor("color", "Name", "name")` |
| Initials avatar + auto-color | `tbl.AddColumnAvatarPlaceholder("abbreviation", "", "40px", App.MASK_CIRCLE, "")`, `tbl.SetColumnAvatarColor("abbreviation", True)`, `tbl.SetColumnTextSize("abbreviation", "lg")` |
| Avatar + title + subtitle | `tbl.AddColumnAvatarTitleSubTitle("icon", "Document", "2rem", "docdescription", "docdoctype", App.MASK_CIRCLE)` |
| Stacked primary + secondary text | `tbl.AddColumnTitleSubTitle("fullname", "Full Name", "mobile")` |
| Clickable email / link / website | `tbl.AddColumnEmail("emailaddress", "Email Address", "emailaddress", App.COLOR_INFO)`, `AddColumnWebsite(...)` |
| Status badge + dynamic color | `tbl.AddColumnBadge("status", "Status", "primary")` + `tbl.SetColumnComputeColor("status", "ComputeStatusColor")` |
| Date / money / thousand / filesize | `AddColumnDate("dob", "Date of Birth")`, `AddColumnMoney("salary", "Stipend")`, `AddColumnThousand(...)`, `AddColumnFileSize(...)` |
| Custom row action icon | `tbl.AddColumnAction("view", "View", "./assets/eye-solid.svg", "#00ff00", "#000000")` |
| Per-row dropdown menu | `tbl.AddColumnDropDownIcon("menu", "Menu", "./assets/ellipsis.svg", "#3f51b5", menuLabelsMap, menuIconsMap)` |
| Hide initially (chooser toggle) | `tbl.SetColumnHidden("telephone")` or `tbl.SetColumnVisible("telephone", False)` |

## 2. Inline-Editable Column Builders (`ChangeRow` Flow)

When building spreadsheet-style grids (`BMA_DESKTOP pgbeneficiary.bas`):
- Text input: `tbl.AddColumnTextBox("firstname", "First Name", False)` (`readOnly = False`)
- Boolean checkbox/switch: `tbl.AddColumnCheckBox("active", "Active", "success", False)`
- Select dropdown: `tbl.AddColumnSelect("provinceid", "Province", False, True, CreateMap())`
- Inline date picker: `tbl.AddColumnDatePicker("inductiondate", "Induction Date", False, "Y-m-d", "D, d M Y", False, False, False, "")` + `tbl.SetColumnLocale("inductiondate", "")`

> **Select vs Computed rule (`pgbeneficiary.bas`):** Do **not** register `SetColumnComputeValue` on an `AddColumnSelect` column. Populate its options map with `tbl.SetColumnOptions(colName, lookupMap)` (or `SetColumnOptionsFromListSort`) *before* `BANano.Await(tbl.SetItemsPaginate(rows))`.

> Always call `tbl.AddDesignerColums`, then `tbl.UpdateColumnVisibility`, then `tbl.MoveBackButton` after adding all columns.

## 3. Computed Values, Colors & Dynamic Row Background Callbacks

Decorate callback subs with `'ignore` to suppress B4J dead-code warnings:

```b4x
' Column text / boolean / color callbacks:
tbl.SetColumnComputeValue("abbreviation", "ComputeValueAbbreviation")
tbl.SetColumnComputeValue("category", "ComputeValueCategory")
tbl.SetColumnComputeColor("status", "ComputeStatusColor")

' Full-row background tint by status (BMA_DESKTOP pgbeneficiary.bas):
tbl.SetComputeRowBackgroundColor("ComputeRowColor")

Private Sub ComputeValueAbbreviation(item As Map) As Object   'ignore
    Return item.Get("fullname")
End Sub

Private Sub ComputeValueCategory(item As Map) As String       'ignore
    Return CategoriesObject.GetDefault(item.Get("category"), "")
End Sub

Private Sub ComputeStatusColor(item As Map) As String         'ignore
    Select Case item.GetDefault("status", "")
        Case "Completed", "Active", "Paid": Return "success"
        Case "Pending", "Processing": Return "warning"
        Case "Failed", "Cancelled", "Overdue": Return "error"
        Case Else: Return "neutral"
    End Select
End Sub

Private Sub ComputeRowColor(item As Map) As String            'ignore
    Select Case item.GetDefault("status", "")
        Case "Dropped Out", "InActive": Return "#ffe5e5"
        Case "Replacement": Return "#e6ffe6"
        Case Else: Return ""
    End Select
End Sub
```
