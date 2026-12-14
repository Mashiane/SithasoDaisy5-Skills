# Auth, Files, Filters, and Realtime (`SDUIPocketBase`)

These signatures are extracted directly from `SDUIPocketBase.bas` (authoritative library source; see [SDUIPocketBase.md](../../sithasodaisy5/components/SDUIPocketBase.md)). Unlike the CRUD/aggregate flows in [verified-api-patterns.md](verified-api-patterns.md), these APIs are **not** exercised in `AddressBookPocketBase` — verify parameter types and PocketBase collection rules before shipping.

## Authentication

- **User auth**:
  - `USER_AUTH_WITH_PASSWORD(email As String, pwd As String) As Map`
  - `USER_ISVALID()` / `USER_TOKEN()` / `USER_MODEL()` / `USER_AUTH_REFRESH()` / `USER_SIGNOUT()`
  - `CREATE_USER(profile As Map) As Map`, `CHANGE_USER_PASSWORD(...)`, `USER_REQUEST_PASSWORD_RESET(...)`, `USER_CONFIRM_PASSWORD_RESET(...)`
- **Admin auth / schema management**:
  - `ADMIN_AUTH_WITH_PASSWORD(email As String, pwd As String) As Map`, `ADMIN_AUTH_REFRESH()`
  - `CREATE_COLLECTION(nameOf As String, colType As String, colSchema As List) As Map`
  - `SetAuthorizationBearerToken(sToken As String)`

## Query Filters

Instead of passing `WHERE` maps by hand, `SDUIPocketBase` exposes fluent filter builders:
- `CLEAR_WHERE()`
- `ADD_WHERE(fld As String, operator As String, value As Object)` / `ADD_OR_WHERE(...)` / `ADD_WHERE_STRING(...)`
- `whereEqual`, `whereNotEqual`, `whereLike`, `whereNotLike`, `whereGreaterThan`, `whereLessThan`, `whereBetween`, plus `OrWhere*`
- `ADD_EXPAND(sexpand As String)` for PocketBase relation expansion
- `SELECT_WHERE()` / `SELECT_WHERE1()` (and `*_FETCH()` variants)

## Files

- Upload/form mutations: `CREATE_FORMDATA(fileField As String) As Map`, `UPDATE_FILE(sid As String, fileField As String, fileObj As Map) As String`, `SetFormFile(fldName As String, fldValue As Object)`
- URL resolution: `BuildFileURL(id As String, fileName As String) As String`, `BuildFileThumbNailURL(id As String, fileName As String, width As String, height As String) As String`, `getFileURL(rec As Map, filesFieldName As String) As String`

## Realtime & Events

- Declared events on `SDUIPocketBase`: `Connect`, `Disconnect`, `ConnectError`, `RealTime`, `Changes`, `Change`, `AuthChange`, `BeforeSend`, `AfterSend`
- Handler prefix matches `eventName` passed to `Initialize` or `InitializeOnConnection`, e.g. `Sub categories_Change(e As BANanoEvent)` or collection-specific subscription callbacks (`Subscribe(Module As Object, TableName As String)`, `SubscribeToRecord`, `UnSubscribe`, `RealtimeSubscribe`, `RealtimePublish`).
