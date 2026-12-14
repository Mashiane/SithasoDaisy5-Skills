---
name: sd5-web-pocketbase
description: Build, query, authenticate, upload files, manage views/schemas, and troubleshoot PocketBase backends with SDUIPocketBase in SithasoDaisy5 (B4J/BANano).
metadata:
  category: domain
  triggers: SDUIPocketBase, PocketBase, OpenPocketBase, UsesPocketBase, InitializeOnConnection, SetSchemaFromDataModel, SELECT_RAW, SELECT_WHERE1_FETCH, CREATE_FORMDATA, USER_AUTH_WITH_PASSWORD, pocketbase.umd.js
---

# SDUIPocketBase

Use this skill for PocketBase schema setup, dynamic collection discovery, connection initialization, CRUD & `*_FETCH` queries, SQL views, multipart file uploads, user/admin authentication, realtime subscriptions, and troubleshooting with `SDUIPocketBase` in SithasoDaisy5 (`B4J`/`BANano`).

## Mandatory App Lifecycle

1. **Register schemas once in `pgIndex.Initialize`** (`AddDatabaseSchemas`):
   - Call `App.AddDataModel("collection", "id", False)` + `App.AddDataModelStrings(...)` / `App.AddDataModelFiles(...)`, **or** hydrate dynamically from PocketBase using `GetDataModels` + `App.AddDataModelFromPocketBase`.
   - `SDUIPocketBase` mutating/fetch methods throw if `Schema.Size = 0`.
2. **Load the PocketBase JS SDK once in `pgIndex.Initialize`**:
   - Call `BANano.Await(App.UsesPocketBase)` before `OpenPocketBase` or `SDUIPocketBase.Initialize`.
3. **Open the shared client once in `pgIndex.Initialize`**:
   - `Main.PocketBase = App.OpenPocketBase(Main.PocketBaseURL, False)`
4. **Create a short-lived `SDUIPocketBase` instance per operation/page query**:
   - Attach it via `db.InitializeOnConnection(Me, Main.PocketBase, "collection", Main.PocketBaseURL, "collection")`.
   - Bind schema (and optional fields) via `db.SetSchemaFromDataModel(App.DataModels)` (and `db.SetFieldsFromDataModel(App.DataModels)`).

```b4x
' In pgIndex.Initialize:
App.AddDataModel("categories", "id", False)
App.AddDataModelStrings("categories", Array("id", "name", "color"))
BANano.Await(App.UsesPocketBase)
Main.PocketBase = App.OpenPocketBase(Main.PocketBaseURL, False)

' In a page module (SDK or direct *_FETCH):
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "categories", Main.PocketBaseURL, "categories")
db.SetSchemaFromDataModel(App.DataModels)
db.CLEAR_WHERE
db.ADD_ORDER_BY("name")
BANano.Await(db.SELECT_ALL_FETCH)   ' or BANano.Await(db.SELECT_ALL)
' Rows are available in db.result (List of Maps) or via Do While db.NextRow
```

## Core Rules

- `SDUIPocketBase` is a registered `.b4xlib` service module, **not** a UI component: never set `ParentID`, never call `AddComponent` or `DesignerCreateView`, and never copy `SDUIPocketBase.bas` into a `.b4xlib` app project.
- Trim `PocketBaseURL` cleanly (no leading/trailing spaces).
- Prefer `USER_AUTH_WITH_PASSWORD` and PocketBase collection API rules on public web apps; never embed admin credentials in public client configs unless operating a trusted internal/operator-only desktop-hosted deployment.
- Notice `FormData` asymmetry: `CREATE_FORMDATA(fileField As String) As Map` expects the **file field name** and returns a `Map`, whereas `UPDATE_FORMDATA(sID As String) As String` expects the **record ID** and returns a `String`.
- Only call `SELECT_RAW` when running Mashy's custom SithasoDaisy5 PocketBase server build, because `SDUIPocketBase.SELECT_RAW` posts to `${baseURL}/api/rawselect` (or use standard `CREATE_VIEW` + `SELECT_VIEW` for SQL views).
- Pair every UI refresh (`SetItemsPaginate`) that uses lookup tables with `BANano.Await(LoadLookup)` beforehand so computed columns/selects have keys ready.

## References

- [SDUIPocketBase component API](../sithasodaisy5/components/SDUIPocketBase.md)
- [Verified API patterns (AddressBookPocketBase & BMA_DESKTOP)](references/verified-api-patterns.md)
- [Auth, files, filters, and realtime](references/auth-files-and-realtime.md)
- [Troubleshooting](references/troubleshooting.md)
- [Web Table companion skill](../sd5-web-table/SKILL.md)
