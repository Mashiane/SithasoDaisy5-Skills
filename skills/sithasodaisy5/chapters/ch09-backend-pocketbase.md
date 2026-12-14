# Chapter 9: PocketBase Backend Lifecycle, Queries & File Uploads (ch09-backend-pocketbase.md)
## SithasoDaisy5 Web Application Layout Blueprint

This blueprint summarizes the mandatory `SDUIPocketBase` lifecycle, schema hydration, `.suffix` range filters, and form/file persistence patterns (see [sd5-web-pocketbase](../../sd5-web-pocketbase/SKILL.md) and [SDUIPocketBase](../components/SDUIPocketBase.md)).

---

## 1. Mandatory App Startup Schema Registration (`pgIndex.Initialize`)

Load the PocketBase JS SDK once with `App.UsesPocketBase`, register schemas (`AddDataModel` + `AddDataModelStrings`), and open the shared connection once before page modules instantiate `SDUIPocketBase`:

```b4j
Sub InitPocketBaseBackend(App As SDUI5App, PbUrl As String)
    App.AddDataModel("tasks", "id", False)
    App.AddDataModelStrings("tasks", Array("id", "title", "status", "due_date", "attachment"))
    BANano.Await(App.UsesPocketBase)
    Main.PocketBase = App.OpenPocketBase(PbUrl.Trim, False)
End Sub
```

## 2. Short-Lived Query Instance & Same-Field Range Filtering

Never copy `SDUIPocketBase.bas` into `.b4xlib` consumer projects and never treat `SDUIPocketBase` as a visual control (`NEG-021`). Bind schemas before queries, and use `.suffix` keys when applying multiple conditions on the same column:

```b4j
Sub LoadOpenTasks(PbUrl As String) As List
    Dim pb As SDUIPocketBase
    pb.InitializeOnConnection(Me, Main.PocketBase, "tasks", PbUrl.Trim, "tasks")
    pb.SetSchemaFromDataModel(App.DataModels)
    pb.CLEAR_WHERE
    pb.ADD_WHERE_STRING("due_date.start", ">=", "2026-01-01")
    pb.ADD_WHERE_STRING("due_date.end", "<=", "2026-12-31")
    pb.ADD_ORDER_BY("due_date")
    Dim rows As List = BANano.Await(pb.SELECT_ALL_FETCH)
    Return rows
End Sub
```

## 3. Multipart File Uploads vs Plain Record Saves

Use `CREATE_FORM` / `UPDATE_FORM` when saving record fields only (`pb.SetField`), and `CREATE_FORMDATA(fileField)` / `UPDATE_FORMDATA(sID)` when uploading attachments. Set `pb.GetFiles = True` when reading download URLs back, and keep `ADD_FIELDS` omitted when fetching document URLs.

```b4j
Sub SaveTaskAttachment(PbUrl As String, Title As String, FileObj As Object) As String
    Dim pb As SDUIPocketBase
    pb.InitializeOnConnection(Me, Main.PocketBase, "tasks", PbUrl.Trim, "tasks")
    pb.SetSchemaFromDataModel(App.DataModels)
    pb.Prepare
    pb.SetField("title", Title)
    pb.SetField("attachment", FileObj)
    Dim res As Map = BANano.Await(pb.CREATE_FORMDATA("attachment"))
    Return res.GetDefault("id", "")
End Sub
```
