# Verified PocketBase API Patterns (`SDUIPocketBase`)

Patterns below are verified against `SDUIPocketBase.bas`, `SDUI5App.bas`, and four external demo/production references:
1. `C:\b4j\workspace\AddressBookPocketBase\B4J` — SithasoDaisy5 CRUD/table/lookup patterns.
2. `C:\SDBMA_1001\B4J\BMA_DESKTOP` — large-scale `sithasodaisy` v1 admin/backend patterns (`*_FETCH`, `CREATE_VIEW`/`SELECT_VIEW`, `GetDataModels`, `CREATE_USER`, `Schema_CreateCollection`).
3. `C:\SDBMA_1001\B4J\BMA_MOBILE` — mobile help-desk admin patterns (`pgadmin.bas`, `pgIndex.bas`, `pglogin.bas`, `pgadddocument.bas`: `SERVER_DATE_TIME`, `SEND_EMAIL_REST`, `GetAffectedID`, `GetDataModelOfTable`, `ADD_FILE_FIELD` file download rule, partitioned per-user collections).
4. `C:\SDBMA_1001\B4J\LMA_MOBILE\LMAMOBILE\B4J` — SithasoDaisy5 participant mobile app (`pgIndex.bas`, `pgLogin.bas`, `pgCheckInOut.bas`, `pgAddDocument.bas`, `pgDocuments.bas`, `pgTimeSheets.bas`: `App.PocketBase_DateTime`, `SetSchemaFromDataModel1`, `.start`/`.end` filters, `GetFiles`, `dataURLtoFile` + `CREATE_FORM`/`UPDATE_FORM`, `SDUI5Preferences` `PropertyBag` → `SetForm`).

> Any `sithasodaisy` v1 UI shell calls (`SDUIShared.*`, `app.PageViewer`) in `BMA_DESKTOP` / `BMA_MOBILE` translate to `App.UI.*` and `App.PageView` in SithasoDaisy5 (as shown directly in `LMAMOBILE`).

## 1. Global Bootstrapping & Selective Schema Hydration (`pgIndex.bas`)

```b4x
' Selective per-table startup hydration (LMAMOBILE & BMA_MOBILE pgIndex.bas):
Main.PocketBase = App.OpenPocketBase(Main.PBServer, False)
Dim dbCol As SDUIPocketBase
dbCol.InitializeOnConnection(Me, Main.PocketBase, "collection", Main.PBServer, "collection")
BANano.Await(dbCol.ADMIN_AUTH_WITH_PASSWORD(Main.AdminUser, Main.AdminPwd))
App.AddDataModelFromPocketBase("bma_beneficiary", BANano.Await(dbCol.GetDataModelOfTable("bma_beneficiary")))

' Or cache all non-partitioned collections via GetDataModels (BMA_DESKTOP pgSignIn.bas):
Dim dbModels As Map = BANano.Await(dbCol.GetDataModels(Main.AdminUser, Main.AdminPwd))
For Each tblName As String In dbModels.Keys
    If tblName.StartsWith("timesheet_") Or tblName.StartsWith("login_") Then Continue
    App.AddDataModelFromPocketBase(tblName, dbModels.Get(tblName))
Next

' Template schemas reused across dynamic per-user tables via SetSchemaFromDataModel1:
App.AddDataModel("timesheet", "id", False)
App.AddDataModelStrings("timesheet", Array("id", "programmeid", "beneficiaryid", "checkindate", "checkintime", "checkoutdate", "checkouttime", "beneficiarydate"))
App.AddDataModelFiles("timesheet", Array("checkinsignaturefile", "checkoutsignaturefile"))
```

*(Security note: never ship admin credentials in untrusted public web bundles; restrict `GetDataModels` / `GetDataModelOfTable` admin hydration to trusted operator contexts or register explicit `App.AddDataModel*` calls in `pgIndex.bas` as in `AddressBookPocketBase`.)*

## 2. Select Lists, Range Filters (`.start`/`.end`), & Fluent Builders

```b4x
' Standard SDK list load:
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "categories", Main.PocketBaseURL, "categories")
db.SetSchemaFromDataModel(App.DataModels)
db.CLEAR_WHERE
db.ADD_ORDER_BY("name")
BANano.Await(db.SELECT_ALL)
BANano.Await(tblCategories.SetItemsPaginate(db.result))

' Same-field range filter via Fetch (LMAMOBILE pgTimeSheets.bas):
' Suffix duplicate column names (.start / .end or .1 / .2) because whereField is a Map!
Dim dbAtt As SDUIPocketBase
dbAtt.InitializeOnConnection(Me, Main.PocketBase, "dbatt", Main.PBServer, timesheetTable)
dbAtt.SetSchemaFromDataModel1("timesheet", App.DataModels)
dbAtt.CLEAR_WHERE
dbAtt.ADD_WHERE_STRING("beneficiaryid", "=", Main.IDNumber)
dbAtt.ADD_WHERE_STRING("checkindate.start", ">=", sStartDate)
dbAtt.ADD_WHERE_STRING("checkindate.end", "<=", sEndDate)
BANano.Await(dbAtt.SELECT_WHERE1_FETCH)

' Fluent builder alternative (LMAMOBILE pgAddDocument.bas):
dbTypes.selectFields(Array("id", "name"))
dbTypes.whereEqual("active", "true")
dbTypes.orderBy(Array("name"))
BANano.Await(dbTypes.SELECT_WHERE1_FETCH)
```

## 3. Targeted Reads (`ADD_FIELDS`, `READ_FIELDS_FETCH`, `READ_BY_STRING_FIELDS_FETCH`)

```b4x
' Lookup map hydration (pgContacts.bas & pgDocuments.bas):
CategoriesObject.Initialize
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "categories", Main.PocketBaseURL, "categories")
db.SetSchemaFromDataModel(App.DataModels)
db.CLEAR_WHERE
db.ADD_ORDER_BY("name")
db.ADD_FIELDS(Array("id", "name"))
BANano.Await(db.SELECT_ALL_FETCH)
Do While db.NextRow
    CategoriesObject.Put(db.GetString("id"), db.GetString("name"))
Loop

' Single record partial fetch by ID or unique field (LMAMOBILE pgPersonalDetails.bas / pgLogin.bas):
Dim rec As Map = BANano.Await(dbBen.READ_FIELDS_FETCH(Main.BenID, Array("id", "firstname", "lastname")))
Dim prov As Map = BANano.Await(dbProv.READ_BY_STRING_FIELDS_FETCH("id", Main.ProvinceID, Array("name")))
```

## 4. Authoritative Server Time, Counts, Custom Extensions & Views

```b4x
' App-level check before any collection is initialized (LMAMOBILE pgLogin.bas):
Dim mTime As Map = BANano.Await(App.PocketBase_DateTime(Main.PBServer))
Dim serverDate As String = App.UI.MvField(mTime.GetDefault("servertime", ""), 1, " ").Trim

' Collection-level server clock (pgCheckInOut.bas & BMA_MOBILE pgadmin.bas):
Dim checkIn As Map = BANano.Await(db.SERVER_DATE_TIME)

' Custom SithasoDaisy5 PocketBase server routes (not in stock PocketBase):
' - SELECT_RAW        -> POST ${baseURL}/api/rawselect
' - SERVER_DATE_TIME  -> POST ${baseURL}/api/servertime
' - SEND_EMAIL_REST   -> POST ${baseURL}/api/sendemail
BANano.Await(db.SELECT_RAW("select gender, count(*) as records from contacts group by gender"))

' Standard PocketBase Views (BMA_DESKTOP pgDashboard.bas):
If db.USER_ISVALID = False Then BANano.Await(db.ADMIN_AUTH_REFRESH)
Dim vnames As List = BANano.Await(db.GetViews(adminEmail, adminPassword))
Dim qry As String = $"select id, count(*) as records from bma_users where verified = true and programmeid = '${progID}'"$
Dim vname As String = $"verified_${progID}"$
If vnames.IndexOf(vname) = -1 Then BANano.Await(db.CREATE_VIEW(vname, qry))
BANano.Await(db.SELECT_VIEW(vname))
Dim records As Int = db.GetRecordsCount
```

## 5. Duplicate Guards, `GetAffectedID`, CRUD & Partitioned Tables

```b4x
' Duplicate check & CRUD (with GetAffectedID so only id returns on write):
db.PrepareRecord
db.SetField("id", sId)
db.SetField("name", sName)
db.GetAffectedID

Select Case Mode
    Case "C"
        Dim existingID As String = BANano.Await(db.READ_ID_BY_STRING_FETCH("name", sName))
        If existingID <> "" Then Return
        Dim nid As String = BANano.Await(db.CREATE_FETCH)     ' or db.CREATE
    Case "U"
        Dim nid As String = BANano.Await(db.UPDATE_FETCH)     ' or db.UPDATE
End Select

' Per-entity dynamic collection upsert using template schema (LMAMOBILE pgLogin.bas / BMA_MOBILE pgadmin.bas):
Dim ts As SDUIPocketBase
ts.InitializeOnConnection(Me, Main.PocketBase, "ts", Main.PBServer, $"timesheet_${Main.IDNumber}"$)
ts.SetSchemaFromDataModel1("timesheet", App.DataModels)
Dim rowID As String = BANano.Await(ts.READ_ID_BY_STRING_FETCH("beneficiarydate", key))
```

## 6. Inline Foreign-Key Quick-Add & Dynamic Collection Creation

```b4x
' Inline select append quick-add (pgContacts.bas / LMAMOBILE pgPersonalDetails.bas):
Dim aid As String = BANano.Await(tblX.READ_ID_BY_STRING_FETCH("name", sname))
If aid = "" Then
    tblX.PrepareRecord
    tblX.SetField("id", tblX.NextID)
    tblX.SetField("name", sname)
    tblX.GetAffectedID
    aid = BANano.Await(tblX.CREATE_FETCH)
End If

' Provisioning a partitioned collection with indexes (BMA_MOBILE pgadmin.bas / BMA_DESKTOP modLMA.bas):
Dim dbCol As SDUIPocketBase
dbCol.InitializeOnConnection(Me, Main.PocketBase, dynName, Main.ServerIP, dynName)
dbCol.SetSchemaFromDataModel1("timesheet", App.DataModels)
dbCol.SchemaAddIndex("beneficiarydate", True)
dbCol.SchemaAddIndex("beneficiaryid,checkindate", False)
BANano.Await(dbCol.ADMIN_AUTH_WITH_PASSWORD(adminEmail, adminPassword))
BANano.Await(dbCol.Schema_CreateCollection(dynName, "base", Null))
```

## 7. Native `SDUI5` Component Bindings (`LMAMOBILE` Patterns)

### `SDUI5Preferences` ↔ `SDUIPocketBase` Two-Way PropertyBag Sync (`pgBankDetails.bas`)
```b4x
' 1. Derive projected READ fields directly from PropertyBag keys:
Dim pb As Map = BANano.Await(prefBank.PropertyBag)
Dim bankFlds As List
bankFlds.Initialize
For Each k As String In pb.Keys
    bankFlds.Add(k)
Next

' 2. Hydrate form from existing record:
Dim rec As Map = BANano.Await(dbBank.READ_BY_STRING_FIELDS_FETCH("idnumber", Main.IDNumber, bankFlds))
If rec.Size > 0 Then prefBank.PropertyBag = rec

' 3. Save with PropertyBag -> SetRecord -> Upsert:
Dim outPb As Map = BANano.Await(prefBank.PropertyBag)
dbBank.PrepareRecord
dbBank.SetRecord(outPb)
dbBank.GetAffectedID
Dim bankID As String = BANano.Await(dbBank.READ_ID_BY_STRING_FETCH("idnumber", Main.IDNumber))
If bankID = "" Then
    dbBank.SetField("id", dbBank.NextID)
    bankID = BANano.Await(dbBank.CREATE_FETCH)
Else
    dbBank.SetField("id", bankID)
    bankID = BANano.Await(dbBank.UPDATE_FETCH)
End If
```

### `SetRecord(rec)` + Targeted Field Reads (`pgQualityAssurance.bas`)
```b4x
Dim rec As Map = BANano.Await(dbBen.READ_BY_STRING_FIELDS_FETCH("idnumber", Main.IDNumber, flds))
BANano.Await(dbBen.SetRecord(rec))
Dim firstName As String = dbBen.GetString("firstname")

' Single-field fetch directly populates cursor for GetString:
BANano.Await(dbBen.READ_FIELDS_FETCH(benId, Array("signature1")))
Dim sig1 As String = dbBen.GetString("signature1")
```

### `SDUI5Table` Computed Subtitle Formatting & Quick Action Updates (`pgTimeSheets.bas`, `pgReasons.bas`)
```b4x
' Format display values and mutate sibling subtitle keys inside SetColumnComputeValue:
Sub checkindatecompute(item As Map) As String   'ignoredeadcode
    Dim dt As String = App.UI.CStr(item.GetDefault("checkindate", ""))
    Dim tIn As String = App.UI.CStr(item.GetDefault("checkintime", ""))
    Dim tOut As String = App.UI.CStr(item.GetDefault("checkouttime", ""))
    If tOut = "" Then
        item.Put("checkintime", $"Time In: ${tIn}"$)
    Else
        item.Put("checkintime", $"Time In: ${tIn}, Time Out: ${tOut}"$)
    End If
    Return App.UI.NiceDate(dt)
End Sub
```
