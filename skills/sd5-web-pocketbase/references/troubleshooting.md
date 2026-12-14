# PocketBase Troubleshooting (`SDUIPocketBase`)

## 1. Runtime Throws `Uses Error: 'BANano.Await(app.UsesPocketBase)' should be added!`

- **Cause:** `App.OpenPocketBase` and `SDUIPocketBase.Initialize` both check `BANano.AssetsIsDefined("PocketBase")` (`pocketbase.umd.js`) and throw if `App.UsesPocketBase` was not awaited first.
- **Fix:** Call `BANano.Await(App.UsesPocketBase)` in `pgIndex.Initialize` before `App.OpenPocketBase(...)`.

## 2. Exception: `please execute SchemaAdd?? first to define your table schema!`

- **Cause:** Calling `CREATE`, `CREATE_FETCH`, `UPDATE_FETCH`, `SELECT_ALL_FETCH`, `CREATE_FORM`, `CREATE_FORMDATA`, or `DELETE_FETCH` when `db.Schema.Size = 0`.
- **Fix:** Register collections in `pgIndex` (`App.AddDataModel*`, `GetDataModels`, or `GetDataModelOfTable` + `AddDataModelFromPocketBase`), then call `db.SetSchemaFromDataModel(App.DataModels)` (or `db.SetSchemaFromDataModel1("template", App.DataModels)` for dynamic per-user tables).

## 3. Range Filter Silently Drops the First Condition (`ADD_WHERE_STRING`)

- **Cause:** `whereField` inside `SDUIPocketBase.bas` is a `Map`. Calling `ADD_WHERE_STRING("checkindate", ">=", sDate)` and then `ADD_WHERE_STRING("checkindate", "<=", eDate)` overwrites `"checkindate"`.
- **Fix:** Suffix duplicate fields (`"checkindate.start"` and `"checkindate.end"`, or `.1` / `.2`), matching `LMAMOBILE pgTimeSheets.bas` and `BMA_DESKTOP pgclassattendance.bas`.

## 4. `ADD_FILE_FIELD` Returns Empty Download URLs When Combined with `ADD_FIELDS`

- **Cause:** `ADD_FIELDS` strips metadata needed to construct PocketBase file URLs (`pgadmin.bas`: `'DO NOT USE FIELDS WHEN GETTING DOCUMENTS`).
- **Fix:** Omit `ADD_FIELDS` when calling `ADD_FILE_FIELD("docfile", "idurl")` + `SELECT_WHERE1`. Set `db.GetFiles = True` when reading file previews and `False` when running ID-only lookups.

## 5. `CREATE_FORM` / `UPDATE_FORM` vs `CREATE_FORMDATA` / `UPDATE_FORMDATA` Signature Mismatch

- **Source contracts (`SDUIPocketBase.bas`):**
  - `CREATE_FORM` → returns `Map`
  - `UPDATE_FORM(sID As String)` → takes record ID, returns `Map`
  - `CREATE_FORMDATA(fileField As String)` → takes **file field name**, returns `Map`
  - `UPDATE_FORMDATA(sID As String)` → takes **record ID**, returns `String`

## 6. Custom PocketBase Endpoints on Stock PocketBase

- `SELECT_RAW` (`/api/rawselect`), `SERVER_DATE_TIME` / `App.PocketBase_DateTime` (`/api/servertime`), and `SEND_EMAIL_REST` (`/api/sendemail`) target Mashy's custom SithasoDaisy5 PocketBase server build. Against stock PocketBase, use `SELECT_ALL`, `SELECT_WHERE1_FETCH`, `CREATE_VIEW` + `SELECT_VIEW`, or `COUNT_ALL`.

## 7. Admin / View Queries Failing After Token Timeout

- Check `If db.USER_ISVALID = False Then BANano.Await(db.ADMIN_AUTH_REFRESH)` before admin/view calls (and never ship superuser credentials in untrusted public browser bundles).

## 8. Leading/Trailing Whitespace in `PocketBaseURL` & Lookup Preload Order

- Trim `PocketBaseURL` cleanly (keep synced with `Files/env.json`).
- `BANano.Await` lookup loaders (`LoadCategories`, `LoadProvinces`) *before* `SetItemsPaginate(db.result)` or `SetOptionsFromMap(...)`.

## 9. Porting Samples from `sithasodaisy` v1 (`BMA_DESKTOP` / `BMA_MOBILE`) to SithasoDaisy5

- Replace `app.AddApp(...)` → `BANano.Await(App.Initialize(Me))`
- Replace `app.PageViewer` → `App.PageView`
- Replace `SDUIShared.*` (`CStr`, `CBool`, `PadRight`, `GetLocalStorage`, `Thousands`, `MvField`) → `App.UI.*`
