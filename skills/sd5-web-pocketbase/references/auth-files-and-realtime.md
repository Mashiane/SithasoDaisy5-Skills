# Auth, Files, Filters, and Realtime (`SDUIPocketBase`)

Auth, file-upload, and view patterns below combine verified usage from `C:\SDBMA_1001\B4J\BMA_DESKTOP` (`pgSignIn.bas`, `pgForgotPassword.bas`, `pgbeneficiary.bas`, `pgbeneficiarydetails.bas`, `pgSignedContracts.bas`) with exact signatures in `SithasoDaisy5\SDUIPocketBase.bas`. Realtime subscriptions are documented strictly from `SDUIPocketBase.bas` signatures.

## 1. User Sign-In (`USER_AUTH_WITH_PASSWORD` + `UserProfile`)

```b4x
Dim dbUsers As SDUIPocketBase
dbUsers.InitializeOnConnection(Me, Main.PocketBase, "dbusers", Main.PocketBaseURL, "users")
dbUsers.SetSchemaFromDataModel(App.DataModels)
dbUsers.SetFieldsFromDataModel(App.DataModels)
BANano.Await(dbUsers.USER_AUTH_WITH_PASSWORD(email.Value.Trim, password.Value.Trim))

Dim up As profileType = dbUsers.UserProfile
If up.Size = 0 Then
    App.PageResume
    BANano.Await(App.ShowSwalErrorWait("Sign In Failed", "Invalid credentials.", "Ok"))
    Return
End If
' Logged-in metadata available on up.email, up.name, up.avatar
```

- **Auth token guard / admin refresh** (`pgDashboard.bas` pattern for admin/view operations):
  ```b4x
  If db.USER_ISVALID = False Then BANano.Await(db.ADMIN_AUTH_REFRESH)
  ```
- **Security rule**: Never hardcode or ship PocketBase superuser/admin email+password in public client `env.json` bundles. Restrict admin operations (`ADMIN_AUTH_WITH_PASSWORD`, `CREATE_VIEW`, `Schema_CreateCollection`, `GetDataModels`) to trusted operator-authenticated flows or server-side scripts, and enforce PocketBase API collection rules.

## 2. User Provisioning, Verification & Password Resets

For custom auth collections (e.g. `bma_users`), override `UsersCollectionName` before creating auth users (`pgbeneficiary.bas` pattern):

```b4x
Dim user As Map = CreateMap()
user.Put("email", sEmail)
user.Put("password", newPwd)
user.Put("passwordConfirm", newPwd)
user.Put("name", sFullName)

dbUsers.UsersCollectionName = "bma_users"
dbUsers.CLEAR_WHERE
Dim created As Map = BANano.Await(dbUsers.CREATE_USER(user))
Dim verRes As Map = BANano.Await(dbUsers.USER_REQUEST_VERIFICATION(sEmail))
```

Additional verified auth methods (`SDUIPocketBase.bas`):
- `CHANGE_USER_PASSWORD(uEmail As String, newPassword As String, confirmPassword As String) As Map`
- `USER_REQUEST_PASSWORD_RESET(email As String) As Boolean` (`pgForgotPassword.bas` — ensure required admin/auth rule context permits reset request)
- `USER_AUTH_REFRESH()`, `USER_ISVALID()`, `USER_TOKEN()`, `USER_MODEL()`, `USER_SIGNOUT()`

## 3. Multipart File Uploads (`PrepareForm`, `CREATE_FORMDATA`, `UPDATE_FORMDATA`)

File attachments use `PrepareForm`, `ADD_FILE_FIELD`, `SetFormField`, and `SetFormFile` (`pgbeneficiarydetails.bas` & `pgSignedContracts.bas`, verified against `SDUIPocketBase.bas` lines 2512 and 2692):

```b4x
dbDocs.PrepareForm
dbDocs.ADD_FILE_FIELD("docfile", "fileurl")
dbDocs.SetFormField("id", sId)
dbDocs.SetFormField("docdescription", sDescription)

Select Case Mode
    Case "C"
        dbDocs.SetFormFile("docfile", fileInput.GetFile)
        ' NOTE: CREATE_FORMDATA takes the FILE FIELD NAME and returns a Map
        Dim createdDoc As Map = BANano.Await(dbDocs.CREATE_FORMDATA("docfile"))
    Case "U"
        If hasNewFile Then dbDocs.SetFormFile("docfile", fileInput.GetFile)
        ' NOTE: UPDATE_FORMDATA takes the RECORD ID and returns a String
        Dim updatedId As String = BANano.Await(dbDocs.UPDATE_FORMDATA(sId))
End Select
```

URL helpers in `SDUIPocketBase.bas`:
- `BuildFileURL(id As String, fileName As String) As String`
- `BuildFileThumbNailURL(id As String, fileName As String, width As String, height As String) As String`
- `getFileURL(rec As Map, filesFieldName As String) As String`
- `EstablishFileUrl(fileField As String, urlField As String)`

## 4. Query Filters

- `CLEAR_WHERE()`
- `ADD_WHERE(fld As String, operator As String, value As Object)` / `ADD_WHERE_STRING(fld As String, operator As String, value As Object)` / `ADD_OR_WHERE(...)`
- `whereEqual`, `whereNotEqual`, `whereLike`, `whereNotLike`, `whereGreaterThan`, `whereLessThan`, `whereBetween`, plus `OrWhere*`
- `ADD_EXPAND(sexpand As String)` for relation expansion
- `SELECT_WHERE()` / `SELECT_WHERE1()` / `SELECT_WHERE1_FETCH()`

## 5. Realtime & Events *(Source API — unexercised in audited demos)*

- Declared events on `SDUIPocketBase`: `Connect`, `Disconnect`, `ConnectError`, `RealTime`, `Changes`, `Change`, `AuthChange`, `BeforeSend`, `AfterSend`
- Methods: `Subscribe(Module As Object, TableName As String)`, `SubscribeToRecord(Module As Object, TableName As String, id As String)`, `UnSubscribe`, `UnSubscribeToRecord`, `RealtimeSubscribe`, `RealtimePublish`.
- Wire handlers with the `eventName` passed to `Initialize` / `InitializeOnConnection`, e.g. `Sub categories_Change(Action As String, Record As Map, TableName As String)`.
