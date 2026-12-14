# CRUD, Inline Editing, Bulk Actions, Pagination, Footers & Export (`SDUI5Table`)

Patterns verified against `SDUI5Table.bas`, `C:\b4j\workspace\AddressBookPocketBase\B4J`, `C:\SDBMA_1001\B4J\LMA_MOBILE\LMAMOBILE\B4J` (`pgDocuments.bas`), and `C:\SDBMA_1001\B4J\BMA_DESKTOP` (`pgbeneficiary.bas` — updated to `SDUI5Table` v5 signatures).

## 1. Toolbar Customization, Badges & Row Spinners

```b4x
' Initialize bulk toolbar controls before/when mounting rows:
tbl.SetToolbarSelectAllChecked(False)
tbl.SetToolbarButtonBadge("deleteall", "0")
tbl.SetToolbarButtonEnable("deleteall", False)
tbl.SetToolbarButtonBadgeColor("deleteall", App.COLOR_PRIMARY)
tbl.SetToolbarButtonBadgeRound("deleteall")
tbl.SetToolbarButtonTextColor("deleteall", App.COLOR_WHITE)

' Custom toolbar action button & tooltip (use local ./assets/*.svg paths per RULE-ASSET-001):
tbl.AddToolbarButtonIcon("extract_emails", "./assets/at.svg", App.COLOR_PRIMARY, App.COLOR_WHITE)
tbl.SetToolbarButtonToolTip("extract_emails", "Extract Email Addresses", App.COLOR_PRIMARY, "left")

' Toggle loading indicators on toolbar or per-row buttons during async calls:
tbl.SetToolbarButtonLoading("deleteall", True)
tbl.SetRowEditLoading(Row, True)
```

Custom toolbar icon button `extract_emails` fires `Private Sub tbl_extract_emails(e As BANanoEvent)`. Custom row `AddColumnAction("view", ...)` fires `Private Sub tbl_viewRow(Row As Int, item As Map)`. Row dropdown `AddColumnDropDownIcon("menu", ...)` fires `Private Sub tbl_MenuItemRow(Row As Int, Action As String, item As Map)`.

## 2. Modal Row CRUD & Pagination Preservation

```b4x
Private Sub tblContacts_Add (e As BANanoEvent)
    e.PreventDefault
    ' ... open modal in CREATE mode
End Sub

Private Sub tblContacts_EditRow (Row As Int, item As Map)
    App.PagePause
    tblContacts.SaveLastAccessedPage
    ' ... read record & open modal in UPDATE mode
End Sub

Private Sub tblContacts_CloneRow (Row As Int, item As Map)
    App.PagePause
    tblContacts.SaveLastAccessedPage
    ' ... read record, assign App.NextID, open modal in CREATE mode
End Sub

Private Sub tblContacts_DeleteRow (Row As Int, item As Map)
    tblContacts.SaveLastAccessedPage
    ' ... confirm via App.ShowSwalConfirmWait, DELETE record, then:
    BANano.Await(MountContacts(False))
    BANano.Await(tblContacts.ShowLastAccessedPage)
End Sub
```

## 3. Inline Cell Editing (`ChangeRow` + `UpdateRow`)

When a user modifies an inline column (`AddColumnTextBox`, `AddColumnSelect`, `AddColumnCheckBox`, `AddColumnDatePicker`):

```b4x
Private Sub tblLearners_ChangeRow (Row As Int, Value As Object, Column As String, item As Map)
    item.Put(Column, Value)
    ' Normalize derived fields (e.g. case, zero-padding, derived DOB/age) then update visible row:
    tblLearners.UpdateRow(Row, item)

    ' Clone & strip non-table/computed/signature fields before persisting:
    Dim rec As Map = BANano.DeepClone(item)
    rec.Remove("signature")

    Dim db As SDUIPocketBase
    db.InitializeOnConnection(Me, Main.PocketBase, "bma_beneficiary", Main.PocketBaseURL, "bma_beneficiary")
    db.SetSchemaFromDataModel(App.DataModels)
    db.SetRecord(rec)
    db.GetAffectedID
    BANano.Await(db.UPDATE_PER_FIELD)

    ' Refresh footer totals against updated dataset:
    Dim summary As Map = tblLearners.SetFooterTotalSumCountColumns(tblLearners.Originals, Array("id", "salary"))
    tblLearners.SetFooterColumn(tblLearners.FirstColumnName, $"Total (${App.UI.Thousands(summary.Get("rowcount"))})"$)
End Sub
```

## 4. Bulk Selection (`SelectAll`, `SelectRow`, `GetAllChecked`, `DeleteAll`)

```b4x
Private Sub SyncBulkDeleteToolbar
    Dim selected As List = tblLearners.GetAllChecked(True)
    tblLearners.SetToolbarButtonEnable("deleteall", selected.Size > 0)
    tblLearners.SetToolbarButtonBadge("deleteall", selected.Size)
End Sub

Private Sub tblLearners_SelectAll (Checked As Boolean)
    SyncBulkDeleteToolbar
End Sub

Private Sub tblLearners_SelectRow (Status As Boolean, Row As Int, item As Map)
    SyncBulkDeleteToolbar
End Sub

Private Sub tblLearners_DeleteAll (e As BANanoEvent)
    e.PreventDefault
    Dim selected As List = tblLearners.GetAllChecked(True)
    If selected.Size = 0 Then Return
    ' ... confirm with user, then loop selected items calling db.DELETE_FETCH(rec.Get("id"))
End Sub
```

## 5. Sorting, Alpha Filter, Footer Totals & Page Events

- **Footer totals & paging**: `SetFooterTotalSumCountColumns(DataSet, cols)` computes `rowcount` and numeric/money/filesize sums across `DataSet` (pass `tbl.Originals` or the filtered list). Re-apply custom footer labels inside `PrevPage`, `NextPage`, and `AlphaClick`:

```b4x
Private Sub tblLearners_PrevPage (e As BANanoEvent)
    e.PreventDefault
    tblLearners.SetFooterColumn(tblLearners.FirstColumnName, $"Total (${sRowCount})"$)
End Sub

Private Sub tblLearners_NextPage (e As BANanoEvent)
    e.PreventDefault
    tblLearners.SetFooterColumn(tblLearners.FirstColumnName, $"Total (${sRowCount})"$)
End Sub

Private Sub tblLearners_AlphaClick (item As String)
    Dim filtered As List = tblLearners.SearchByAlphabet(item, "lastname")
    BANano.Await(tblLearners.SetItems(filtered))
    Dim summary As Map = tblLearners.SetFooterTotalSumCountColumns(filtered, Array("id", "salary"))
    tblLearners.SetFooterColumn(tblLearners.FirstColumnName, $"Total (${App.UI.Thousands(summary.Get("rowcount"))})"$)
End Sub

Private Sub tblLearners_HeaderClick (HeaderName As String, Status As Boolean)
    Dim sb As Map = CreateMap()
    sb.Put(HeaderName, Status)
    BANano.SetLocalStorage2("learners_order", BANano.ToJson(sb))
    BANano.Await(MountLearners)
End Sub

Private Sub tblLearners_Refresh (e As BANanoEvent)
    e.PreventDefault
    BANano.SetLocalStorage2("learners_order", "")
    BANano.Await(MountLearners)
    BANano.Await(tblLearners.RefreshColumnVisibility)
End Sub
```

## 6. CSV & Excel Exports

- **Quick CSV download**:
  ```b4x
  Dim csv As String = BANano.Await(tblLearners.ExportToCSV(True, ",", True))
  App.Download(csv, "Learners.csv")
  ```
- **Excel report (`ExportToXls` + `SDUI5ExcelReport`)**: Resolve foreign-key IDs onto display labels (`CategoriesObject.GetDefault(...)`) before calling `report.SetRows(Result)` and `BANano.Await(report.execute)`.
