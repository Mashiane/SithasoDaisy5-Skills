# CRUD Events, Pagination Preservation & Export (`SDUI5Table`)

Patterns verified against `SDUI5Table.bas`, `C:\b4j\workspace\AddressBookPocketBase\B4J` (`pgCategories.bas`, `pgProvinces.bas`, `pgContacts.bas`), and `C:\SDBMA_1001\B4J\LMA_MOBILE\LMAMOBILE\B4J` (`pgDocuments.bas`).

## 1. Event Handler Signatures

Wire handlers using `${mEventName}_<Event>` (`tblContacts_...`):

```b4x
Private Sub tblContacts_Add (e As BANanoEvent)
    e.PreventDefault
    ' ... open modal in CREATE mode
End Sub

Private Sub tblContacts_EditRow (Row As Int, item As Map)
    App.PagePause
    tblContacts.SaveLastAccessedPage
    Dim sID As String = item.Get("id")
    ' ... read fresh record & show modal in UPDATE mode
End Sub

Private Sub tblContacts_CloneRow (Row As Int, item As Map)
    App.PagePause
    tblContacts.SaveLastAccessedPage
    Dim sID As String = item.Get("id")
    ' ... read record, assign App.NextID, open modal in CREATE mode
End Sub

Private Sub tblContacts_DeleteRow (Row As Int, item As Map)
    tblContacts.SaveLastAccessedPage
    ' ... confirm via App.ShowSwalConfirmWait, DELETE record, then:
    BANano.Await(MountContacts(False))
    BANano.Await(tblContacts.ShowLastAccessedPage)
End Sub

Private Sub tblContacts_Back (e As BANanoEvent)
    e.PreventDefault
    pgDashboard.Show(App)
End Sub

' Custom AddColumnAction("view", ...) fires `<tbl>_<actionName>Row`:
Private Sub tbldocuments_viewRow (Row As Int, item As Map)
    Dim sfileurl As String = item.Get("fileurl")
    App.UI.OpenURLTab(sfileurl)
End Sub
```

## 2. Preserving Pagination vs Resetting to Page 1

- **On initial load / user refresh**: `BANano.Await(tblContacts.SetItemsPaginate(db.result))` resets `iCurrentPage = 1` and updates column/alpha choosers and totals.
- **After row Edit / Clone / Delete (or modal Cancel)**: call `tblContacts.SaveLastAccessedPage` when entering the action, reload via `BANano.Await(MountContacts(False))`, and return to the same page with `BANano.Await(tblContacts.ShowLastAccessedPage)`.
- **Explicit Refresh (`tbl*_Refresh`)**:

```b4x
Private Sub tblContacts_Refresh (e As BANanoEvent)
    e.PreventDefault
    BANano.SetLocalStorage2("contacts_order", "")
    App.PagePause
    BANano.Await(MountContacts(False))
    BANano.Await(tblContacts.RefreshColumnVisibility)
    App.PageResume
End Sub
```

## 3. Excel Export (`ExportToXls`) with Foreign-Key Resolution

Resolve foreign-key IDs to display labels before passing rows to `SDUI5ExcelReport`:

```b4x
Private Sub tblContacts_ExportToXls (e As BANanoEvent)
    e.PreventDefault
    App.PagePause
    BANano.Await(LoadCategories)
    BANano.Await(LoadProvinces)
    Dim db As SDUIPocketBase
    db.InitializeOnConnection(Me, Main.PocketBase, "contacts", Main.PocketBaseURL, "contacts")
    db.SetSchemaFromDataModel(App.DataModels)
    db.CLEAR_WHERE
    db.ADD_ORDER_BY("fullname")
    BANano.Await(db.SELECT_ALL)
    Dim Result As List = db.result
    For i = 0 To Result.Size - 1
        Dim rec As Map = Result.Get(i)
        rec.Put("category", CategoriesObject.GetDefault(rec.Get("category"), ""))
        rec.Put("province", ProvincesObject.GetDefault(rec.Get("province"), ""))
        Result.Set(i, rec)
    Next
    ' ... bind Result to SDUI5ExcelReport and BANano.Await(report.execute)
    App.PageResume
End Sub
```
