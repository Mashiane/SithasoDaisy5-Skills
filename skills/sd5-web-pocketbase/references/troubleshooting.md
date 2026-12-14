# PocketBase Troubleshooting (`SDUIPocketBase`)

## 1. Runtime Throws `Uses Error: 'BANano.Await(app.UsesPocketBase)' should be added!`

- **Cause:** `App.OpenPocketBase` and `SDUIPocketBase.Initialize` both check `BANano.AssetsIsDefined("PocketBase")` (`pocketbase.umd.js`) and throw if `App.UsesPocketBase` was not awaited first.
- **Fix:** Call `BANano.Await(App.UsesPocketBase)` in `pgIndex.Initialize` before `App.OpenPocketBase(...)`.

## 2. Exception: `please execute SchemaAdd?? first to define your table schema!`

- **Cause:** Calling `CREATE`, `CREATE_FETCH`, `UPDATE_FETCH`, `SELECT_ALL_FETCH`, `CREATE_FORMDATA`, or `DELETE_FETCH` when `db.Schema.Size = 0`.
- **Fix:** Register collections in `pgIndex` (`App.AddDataModel*` or `App.AddDataModelFromPocketBase`), then call `db.SetSchemaFromDataModel(App.DataModels)` (and `db.SetFieldsFromDataModel(App.DataModels)` when mapping field lists) immediately after `db.InitializeOnConnection(...)`.

## 3. `CREATE_FORMDATA` vs `UPDATE_FORMDATA` Signature Mismatch

- **Cause:** Passing a record ID to `CREATE_FORMDATA` or assigning its result to a `String`, OR passing the file-field name to `UPDATE_FORMDATA`.
- **Source contract (`SDUIPocketBase.bas` lines 2512 & 2692):**
  - `CREATE_FORMDATA(fileField As String) As Map` → pass the **file field name**, read returned `Map`.
  - `UPDATE_FORMDATA(sID As String) As String` → pass the **record ID**, read returned `String`.

## 4. Admin / View Queries Failing After Token Timeout

- **Cause:** Creating or reading protected PocketBase SQL views after the auth session expired.
- **Fix:** Check `If db.USER_ISVALID = False Then BANano.Await(db.ADMIN_AUTH_REFRESH)` before view/schema calls (never ship superuser credentials to untrusted public browser builds).

## 5. Leading or Trailing Whitespace in `PocketBaseURL`

- **Symptom:** Requests fail or resolve unexpectedly (for example, `" http://127.0.0.1:1001"` in `AddressBookPocketBase.b4j`).
- **Fix:** Trim `PocketBaseURL` and keep it aligned with `Files/env.json`.

## 6. `SELECT_RAW` Returns Empty or 404 on Stock PocketBase

- **Cause:** `SDUIPocketBase.SELECT_RAW` sends a `POST` to `${baseURL}/api/rawselect` rather than PocketBase's built-in `/api/collections/...` endpoints.
- **Fix:** Use `SELECT_RAW` only with Mashy's custom PocketBase binary/server build; against standard PocketBase, use `SELECT_ALL`, `SELECT_WHERE1_FETCH`, `CREATE_VIEW` + `SELECT_VIEW`, or `COUNT_ALL`.

## 7. Missing Lookup Labels in `SDUI5Table` or `SDUI5Select`

- **Cause:** Binding table rows with `SetItemsPaginate(db.result)` before foreign-key maps (`CategoriesObject`, `ProvincesObject`) are populated.
- **Fix:** `BANano.Await(LoadCategories)` and `BANano.Await(LoadProvinces)` *before* `BANano.Await(tbl.SetItemsPaginate(db.result))` and *before* `SetOptionsFromMap(...)`.

## 8. Porting Samples from `sithasodaisy` v1 (`BMA_DESKTOP`) to SithasoDaisy5

- Replace `app.AddApp(...)` → `BANano.Await(App.Initialize(Me))`
- Replace `app.PageViewer` → `App.PageView`
- Replace `SDUIShared.*` (`CStr`, `GetLocalStorage`, `Thousands`, `MvField`) → `App.UI.*`
