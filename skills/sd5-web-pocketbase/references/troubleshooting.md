# PocketBase Troubleshooting (`SDUIPocketBase`)

## 1. Runtime Throws `Uses Error: 'BANano.Await(app.UsesPocketBase)' should be added!`

- **Cause:** `App.OpenPocketBase` and `SDUIPocketBase.Initialize` both check `BANano.AssetsIsDefined("PocketBase")` (`pocketbase.umd.js`) and throw if `App.UsesPocketBase` was not awaited first.
- **Fix:** Call `BANano.Await(App.UsesPocketBase)` in `pgIndex.Initialize` before `App.OpenPocketBase(...)`.

## 2. `CREATE` Fails with Schema Exception (`please execute SchemaAdd?? first`)

- **Cause:** Calling `db.CREATE` when `db.Schema.Size = 0`.
- **Fix:** Register collections in `pgIndex` (`App.AddDataModel` + `App.AddDataModelStrings`) and call `db.SetSchemaFromDataModel(App.DataModels)` right after `db.InitializeOnConnection(...)` (or use `db.SchemaAddText(...)` / `db.SchemaAdd*` explicitly).

## 3. Leading or Trailing Whitespace in `PocketBaseURL`

- **Symptom:** Requests fail or resolve unexpectedly (for example, `" http://127.0.0.1:1001"` in `AddressBookPocketBase.b4j`).
- **Fix:** Trim `PocketBaseURL` and keep it aligned with `Files/env.json`.

## 4. `SELECT_RAW` Returns Empty or 404 on Stock PocketBase

- **Cause:** `SDUIPocketBase.SELECT_RAW` sends a `POST` to `${baseURL}/api/rawselect` rather than PocketBase's built-in `/api/collections/...` endpoints.
- **Fix:** Use `SELECT_RAW` only with Mashy's custom PocketBase binary/server build; against standard PocketBase, use `SELECT_ALL` / `SELECT_WHERE` / `COUNT_ALL`.

## 5. Missing Lookup Labels in `SDUI5Table` or `SDUI5Select`

- **Cause:** Binding table rows with `SetItemsPaginate(db.result)` before foreign-key maps (`CategoriesObject`, `ProvincesObject`) are populated.
- **Fix:** `BANano.Await(LoadCategories)` and `BANano.Await(LoadProvinces)` *before* `BANano.Await(tbl.SetItemsPaginate(db.result))` and *before* `SetOptionsFromMap(...)`.

## 6. Reusing `SDUIPocketBase` Instances Across Queries

- Always call `db.CLEAR_WHERE` before setting new filters/orderings, and `db.PrepareRecord` before populating fields with `db.SetField(...)` for `CREATE`/`UPDATE`.
