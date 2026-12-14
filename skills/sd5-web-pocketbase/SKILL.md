---
name: sd5-web-pocketbase
description: Build, query, authenticate, and troubleshoot PocketBase backends with SDUIPocketBase in SithasoDaisy5 (B4J/BANano).
metadata:
  category: domain
  triggers: SDUIPocketBase, PocketBase, OpenPocketBase, UsesPocketBase, InitializeOnConnection, SetSchemaFromDataModel, SELECT_RAW, pocketbase.umd.js
---

# SDUIPocketBase

Use this skill for PocketBase schema setup, connection initialization, CRUD operations, aggregate queries, file URLs, auth, realtime subscriptions, and troubleshooting with `SDUIPocketBase` in SithasoDaisy5 (`B4J`/`BANano`).

## Mandatory App Lifecycle

1. **Register schemas once in `pgIndex.Initialize`** (`AddDatabaseSchemas`):
   - Call `App.AddDataModel("collection", "id", False)` and `App.AddDataModelStrings("collection", Array("id", ...))` (or configure `SchemaAdd*` per instance).
   - `SDUIPocketBase.CREATE` throws if `Schema.Size = 0`.
2. **Load the PocketBase JS SDK once in `pgIndex.Initialize`**:
   - Call `BANano.Await(App.UsesPocketBase)` before `OpenPocketBase` or `SDUIPocketBase.Initialize`.
3. **Open the shared client once in `pgIndex.Initialize`**:
   - `Main.PocketBase = App.OpenPocketBase(Main.PocketBaseURL, False)`
4. **Create a short-lived `SDUIPocketBase` instance per operation/page query**:
   - Attach it via `db.InitializeOnConnection(Me, Main.PocketBase, "collection", Main.PocketBaseURL, "collection")`.
   - Bind schema via `db.SetSchemaFromDataModel(App.DataModels)`.

```b4x
' In pgIndex.Initialize:
App.AddDataModel("categories", "id", False)
App.AddDataModelStrings("categories", Array("id", "name", "color"))
BANano.Await(App.UsesPocketBase)
Main.PocketBase = App.OpenPocketBase(Main.PocketBaseURL, False)

' In a page module:
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "categories", Main.PocketBaseURL, "categories")
db.SetSchemaFromDataModel(App.DataModels)
db.CLEAR_WHERE
db.ADD_ORDER_BY("name")
BANano.Await(db.SELECT_ALL)
' Rows are available in db.result (List of Maps) or via Do While db.NextRow
```

## Core Rules

- `SDUIPocketBase` is a registered `.b4xlib` service module, **not** a UI component: never set `ParentID`, never call `AddComponent` or `DesignerCreateView`, and never copy `SDUIPocketBase.bas` into a `.b4xlib` app project.
- Trim `PocketBaseURL` cleanly (no leading/trailing spaces).
- Check duplicates before `CREATE` when uniqueness matters using `BANano.Await(db.READ_ID_BY("field", value))`.
- Only call `SELECT_RAW` when running Mashy's SithasoDaisy5 PocketBase server build, because `SDUIPocketBase.SELECT_RAW` posts to `${baseURL}/api/rawselect` (not a stock PocketBase endpoint).
- Pair every UI refresh (`SetItemsPaginate`) that uses lookup tables with `BANano.Await(LoadLookup)` beforehand so computed columns/selects have keys ready.

## References

- [SDUIPocketBase component API](../sithasodaisy5/components/SDUIPocketBase.md)
- [Verified API patterns (AddressBookPocketBase)](references/verified-api-patterns.md)
- [Auth, files, and realtime (source API)](references/auth-files-and-realtime.md)
- [Troubleshooting](references/troubleshooting.md)
- [Web Table companion skill](../sd5-web-table/SKILL.md)
