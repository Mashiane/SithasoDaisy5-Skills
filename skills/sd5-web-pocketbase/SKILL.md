---
name: sd5-web-pocketbase
description: Build, query, authenticate, upload files, manage views/schemas, and troubleshoot PocketBase backends with SDUIPocketBase in SithasoDaisy5 (B4J/BANano).
metadata:
  category: domain
  triggers: SDUIPocketBase, PocketBase, OpenPocketBase, UsesPocketBase, InitializeOnConnection, SetSchemaFromDataModel, SELECT_RAW, SELECT_WHERE1_FETCH, CREATE_FORMDATA, CREATE_FORM, USER_AUTH_WITH_PASSWORD, SERVER_DATE_TIME, SEND_EMAIL_REST, pocketbase.umd.js
---

# SDUIPocketBase

Use this skill for PocketBase schema setup, selective/dynamic collection discovery, connection initialization, CRUD & `*_FETCH` queries, SQL views, multipart file & signature uploads, user/admin authentication, server-time/email endpoints, realtime subscriptions, and troubleshooting with `SDUIPocketBase` in SithasoDaisy5 (`B4J`/`BANano`).

## Mandatory App Lifecycle

1. **Register schemas once in `pgIndex.Initialize`** (`AddDatabaseSchemas`):
   - Declare explicitly (`App.AddDataModel` + `App.AddDataModelStrings` / `App.AddDataModelFiles`), **or** hydrate dynamically via `GetDataModels` / per-table `GetDataModelOfTable` + `App.AddDataModelFromPocketBase`.
   - For per-entity dynamic tables (`timesheet_${id}`, `login_${id}`), register a reusable template model (`"timesheet"`, `"login"`) and bind with `db.SetSchemaFromDataModel1("timesheet", App.DataModels)`.
   - `SDUIPocketBase` mutating/fetch methods throw if `Schema.Size = 0`.
2. **Load the PocketBase JS SDK once in `pgIndex.Initialize`**:
   - Call `BANano.Await(App.UsesPocketBase)` before `OpenPocketBase` or `SDUIPocketBase.Initialize`.
3. **Open the shared client once in `pgIndex.Initialize`**:
   - `Main.PocketBase = App.OpenPocketBase(Main.PocketBaseURL, False)`
4. **Create a short-lived `SDUIPocketBase` instance per operation/page query**:
   - Attach it via `db.InitializeOnConnection(Me, Main.PocketBase, "collection", Main.PocketBaseURL, "collection")`.
   - Bind schema (and optional fields) via `db.SetSchemaFromDataModel(App.DataModels)` (or `SetSchemaFromDataModel1` for dynamic tables).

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
```

## Core Rules

- `SDUIPocketBase` is a registered `.b4xlib` service module, **not** a UI component: never set `ParentID`, never call `AddComponent` or `DesignerCreateView`, and never copy `SDUIPocketBase.bas` into a `.b4xlib` app project.
- Trim `PocketBaseURL` cleanly (no leading/trailing spaces).
- Prefer `USER_AUTH_WITH_PASSWORD` (`up.verified` check) and PocketBase collection API rules on public web apps; never embed admin credentials in public client configs unless operating a trusted internal/operator-only desktop-hosted deployment.
- **Same-field range filters**: `whereField` is a `Map`, so multiple `ADD_WHERE` / `ADD_WHERE_STRING` filters on the same column require unique `.suffix` keys (e.g., `"checkindate.start"` and `"checkindate.end"`).
- **Document downloads**: Do not combine `ADD_FIELDS` with `ADD_FILE_FIELD` (`pgadmin.bas`: `'DO NOT USE FIELDS WHEN GETTING DOCUMENTS`). Toggle `db.GetFiles = True` when reading file URLs/previews and `False` for fast ID checks.
- **Form vs FormData asymmetry**:
  - `CREATE_FORM As Map` / `UPDATE_FORM(sID As String) As Map`
  - `CREATE_FORMDATA(fileField As String) As Map` / `UPDATE_FORMDATA(sID As String) As String`
- **Custom SithasoDaisy5 PocketBase server extensions**: `SELECT_RAW` (`/api/rawselect`), `SERVER_DATE_TIME` / `App.PocketBase_DateTime` (`/api/servertime`), and `SEND_EMAIL_REST` (`/api/sendemail`) target Mashy's custom PocketBase server build, not stock PocketBase.
- Call `db.GetAffectedID` before `CREATE`/`UPDATE`/`CREATE_FORM`/`UPDATE_FORM` when you only need the affected record ID back.

## References

- [SDUIPocketBase component API](../sithasodaisy5/components/SDUIPocketBase.md)
- [Verified API patterns (AddressBookPocketBase, BMA_DESKTOP, BMA_MOBILE, LMAMOBILE)](references/verified-api-patterns.md)
- [Auth, files, filters, and realtime](references/auth-files-and-realtime.md)
- [Troubleshooting](references/troubleshooting.md)
- [Web Table companion skill](../sd5-web-table/SKILL.md)
