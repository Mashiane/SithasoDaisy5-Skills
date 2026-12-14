# Auth, Files, Filters, and Realtime (`SDUIPocketBase`)

Auth, file-upload, download, and view patterns below combine verified usage from `C:\SDBMA_1001\B4J\BMA_DESKTOP`, `C:\SDBMA_1001\B4J\BMA_MOBILE`, and `C:\SDBMA_1001\B4J\LMA_MOBILE\LMAMOBILE\B4J` with exact signatures in `SithasoDaisy5\SDUIPocketBase.bas`. Realtime subscriptions are documented strictly from `SDUIPocketBase.bas` signatures.

## 1. User Sign-In (`USER_AUTH_WITH_PASSWORD`, `UserProfile`, `UserRecord`, `verified`)

```b4x
' Role-switched or custom auth collection sign-in (LMAMOBILE pgLogin.bas / BMA_MOBILE pglogin.bas):
Dim dbUsers As SDUIPocketBase
dbUsers.InitializeOnConnection(Me, Main.PocketBase, "dbusers", Main.PBServer, "bma_users")
dbUsers.UsersCollectionName = "bma_users"   ' default is "users"
dbUsers.SetSchemaFromDataModel(App.DataModels)
BANano.Await(dbUsers.USER_AUTH_WITH_PASSWORD(txtEmail.Value.Trim.ToLowerCase, txtPassword.Value.Trim))

Dim up As profileType = dbUsers.UserProfile
If up.Size = 0 Then
    App.PageResume
    BANano.Await(App.ShowSwalErrorWait("Sign In Failed", "Invalid credentials.", "Ok"))
    Return
End If
If up.verified = False Then
    App.PageResume
    BANano.Await(App.ShowSwalErrorWait("Verify Email", "Please verify your email address first.", "Ok"))
    Return
End If
Dim userRec As Map = dbUsers.UserRecord   ' raw auth record Map
```

- **Auth token guard / admin refresh** (`BMA_DESKTOP pgDashboard.bas`):
  ```b4x
  If db.USER_ISVALID = False Then BANano.Await(db.ADMIN_AUTH_REFRESH)
  ```
- **Security rule**: Never hardcode or ship PocketBase superuser/admin email+password in public client `env.json` bundles. Restrict admin operations (`ADMIN_AUTH_WITH_PASSWORD`, `CREATE_VIEW`, `Schema_CreateCollection`, `GetDataModels`, `GetDataModelOfTable`) to trusted operator-authenticated flows or server-side scripts, and enforce PocketBase API collection rules.

## 2. User Provisioning, Support Lifecycle & Password Resets (`pgadmin.bas`)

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

Additional verified methods (`SDUIPocketBase.bas`):
- `CHANGE_USER_PASSWORD(uEmail As String, newPassword As String, confirmPassword As String) As Map`
- `USER_REQUEST_PASSWORD_RESET(email As String) As Boolean`
- `USER_AUTH_REFRESH()`, `USER_ISVALID()`, `USER_TOKEN()`, `USER_MODEL()`, `USER_SIGNOUT()`
- `SEND_EMAIL_REST(toEmail As String, Subject As String, Message As String) As Map` *(custom `${baseURL}/api/sendemail` server route)*

## 3. Form vs FormData File Uploads (`CREATE_FORM` / `UPDATE_FORM` / `CREATE_FORMDATA` / `UPDATE_FORMDATA`)

Exact signatures verified in `SithasoDaisy5\SDUIPocketBase.bas`:

| Method | Expected Argument | Return Type | When used in `BMA_MOBILE` / `LMAMOBILE` |
|---|---|---|---|
| `CREATE_FORM()` | _(none)_ | `Map` | Form/file creation (e.g. `pgCheckInOut.bas` canvas check-in) |
| `UPDATE_FORM(sID)` | Record `id` (`String`) | `Map` | Form/file updates (e.g. `pgCheckInOut.bas` canvas check-out) |
| `CREATE_FORMDATA(fileField)` | File field name (`String`) | `Map` | Document file uploads (`pgAddDocument.bas` / `pgadddocument.bas`) |
| `UPDATE_FORMDATA(sID)` | Record `id` (`String`) | `String` | Document metadata / conditional file replace (`pgadddocument.bas`) |

### `SDUI5Preferences` PropertyBag Upload (`LMAMOBILE pgAddDocument.bas`)
```b4x
Dim pb As Map = BANano.Await(prefAddDocument.PropertyBag)
Dim fileObj As Map = prefAddDocument.GetPropertyFile("docfile")
Dim fd As FileObject = BANano.Await(App.GetFileDetails(fileObj))
If fd.Extension.ToLowerCase <> "pdf" Or BANano.parseInt(fd.FileSize) > 5242880 Then Return

dbDocs.PrepareForm
dbDocs.SetForm(pb)
dbDocs.SetFormFile("docfile", fileObj)
dbDocs.GetAffectedID
Dim nf As Map = BANano.Await(dbDocs.CREATE_FORMDATA("docfile"))
Dim newId As String = nf.GetDefault("id", "")
```

### Signature / Canvas File Upload & `GetFiles` Toggle (`LMAMOBILE pgCheckInOut.bas`)
```b4x
' Load record with resolved file URLs for preview:
dbAtt.GetFiles = True
Dim rec As Map = BANano.Await(dbAtt.READ_BY_STRING_FIELDS_FETCH("beneficiarydate", key, Array("id", "checkinsignaturefile")))

' Turn off file resolution for fast existence checks:
dbAtt.GetFiles = False
Dim checkInID As String = BANano.Await(dbAtt.READ_ID_BY_STRING_FETCH("beneficiarydate", key))

' Upload base64 canvas image as binary file:
Dim outFile As Object = BANano.Await(App.UI.dataURLtoFile(Data, "sign_out.jpg"))
dbAtt.PrepareForm
dbAtt.SetFormField("id", AttendanceID)
dbAtt.SetFormField("checkoutdate", txtDateOut.Value)
dbAtt.SetFormField("checkoutsignaturefile", outFile)
dbAtt.GetAffectedID
Dim updated As Map = BANano.Await(dbAtt.UPDATE_FORM(AttendanceID))
```

### Downloading Attached Documents (`BMA_MOBILE pgadmin.bas`)
```b4x
' DO NOT USE ADD_FIELDS when calling ADD_FILE_FIELD (needs id + collection + file metadata)
dbDocs.CLEAR_WHERE
dbDocs.ADD_WHERE_STRING("docdoctype", "=", docTypeId)
dbDocs.ADD_WHERE_STRING("docidnumber", "=", idNumber)
dbDocs.ADD_FILE_FIELD("docfile", "idurl")
BANano.Await(dbDocs.SELECT_WHERE1)
Do While dbDocs.NextRow
    BANano.Await(App.DownloadFileByURLNewName(dbDocs.GetString("idurl"), dbDocs.GetString("docfilename"), $"${idNumber}_doc.pdf"$))
Loop
```

### Conditional File Replacement on Update (`BMA_MOBILE pgadddocument.bas`)
```b4x
Dim oldFile As Object = filedoc.GetFile
If BANano.IsNull(oldFile) = False Then
    dbDocs.SetFormField("docfile", oldFile)
    dbDocs.SetFormField("docfilename", filedoc.FileName)
End If
Dim updatedId As String = BANano.Await(dbDocs.UPDATE_FORMDATA(txtid.Value))
```

## 4. Realtime & Events *(Source API — unexercised in audited demos)*

- Declared events on `SDUIPocketBase`: `Connect`, `Disconnect`, `ConnectError`, `RealTime`, `Changes`, `Change`, `AuthChange`, `BeforeSend`, `AfterSend`
- Methods: `Subscribe(Module As Object, TableName As String)`, `SubscribeToRecord(Module As Object, TableName As String, id As String)`, `UnSubscribe`, `UnSubscribeToRecord`, `RealtimeSubscribe`, `RealtimePublish`.
- Wire handlers with the `eventName` passed to `Initialize` / `InitializeOnConnection`, e.g. `Sub categories_Change(Action As String, Record As Map, TableName As String)`.
