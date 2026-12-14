# Verified PocketBase API Patterns (`SDUIPocketBase`)

Patterns below are verified against `SDUIPocketBase.bas`, `SDUI5App.bas`, and two external production/demo references:
1. `C:\b4j\workspace\AddressBookPocketBase\B4J` (`AddressBookPocketBase.b4j`, `pgIndex.bas`, `pgDashboard.bas`, `pgCategories.bas`, `pgProvinces.bas`, `pgContacts.bas`) — SithasoDaisy5 CRUD/table/lookup patterns.
2. `C:\SDBMA_1001\B4J\BMA_DESKTOP` (`SDBeneficiaryManagement.b4j`, `pgSignIn.bas`, `pgDashboard.bas`, `pgclassattendance.bas`, `pgbeneficiary.bas`, `pgbeneficiarydetails.bas`, `pgSignedContracts.bas`, `modLMA.bas`) — large-scale production patterns (`sithasodaisy` v1 app shell adapted here to `SDUI5App` / `App.UI`, using `SDUIPocketBase` methods verified in `SithasoDaisy5\SDUIPocketBase.bas`).

## 1. Global Bootstrapping (`pgIndex.bas` + `Main`)

```b4x
' In Main.Process_Globals:
Public PocketBaseURL As String = "http://127.0.0.1:1001"
Public PocketBase As BANanoObject

' In pgIndex.Initialize:
BANano.Await(App.Initialize(Me))
BANano.Await(AddDatabaseSchemas)
BANano.Await(App.UsesPocketBase)
Main.PocketBase = App.OpenPocketBase(Main.PocketBaseURL, False)

Sub AddDatabaseSchemas
    App.AddDataModel("categories", "id", False)
    App.AddDataModelStrings("categories", Array("id", "name", "color"))
    App.AddDataModel("documents", "id", False)
    App.AddDataModelStrings("documents", Array("id", "docidnumber", "docdoctype", "docdescription"))
    App.AddDataModelFiles("documents", Array("docfile"))
End Sub
```

## 2. Dynamic Schema Caching from PocketBase (`GetDataModels`)

When an operator-authenticated app has dozens of PocketBase collections, schemas can be fetched once after sign-in (`pgSignIn.bas` pattern) and hydrated into `App.DataModels`:

```b4x
' Run once after operator sign-in (never ship admin credentials in untrusted public web builds):
Dim dbCollections As SDUIPocketBase
dbCollections.InitializeOnConnection(Me, Main.PocketBase, "collections", Main.PocketBaseURL, "collections")
Dim dbModels As Map = BANano.Await(dbCollections.GetDataModels(adminEmail, adminPassword))
For Each tblName As String In dbModels.Keys
    Dim flds As Map = dbModels.Get(tblName)
    App.AddDataModelFromPocketBase(tblName, flds)
Next
```

## 3. Select Lists (`SELECT_ALL`, `SELECT_ALL_FETCH`, `SELECT_WHERE1_FETCH`)

```b4x
' Standard SDK list load:
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "categories", Main.PocketBaseURL, "categories")
db.SetSchemaFromDataModel(App.DataModels)
db.CLEAR_WHERE
db.ADD_ORDER_BY("name")
BANano.Await(db.SELECT_ALL)
BANano.Await(tblCategories.SetItemsPaginate(db.result))

' Direct Fetch filtered query (BMA_DESKTOP pgclassattendance.bas pattern):
Dim dbAtt As SDUIPocketBase
dbAtt.InitializeOnConnection(Me, Main.PocketBase, "dbatt", Main.PocketBaseURL, "bma_attendanceregister")
dbAtt.SetSchemaFromDataModel(App.DataModels)
dbAtt.CLEAR_WHERE
dbAtt.ADD_WHERE_STRING("checkindate", ">=", sStartDate)
dbAtt.ADD_WHERE_STRING("checkindate", "<=", sEndDate)
dbAtt.ADD_WHERE_STRING("programmeid", "=", sProgrammeID)
BANano.Await(dbAtt.SELECT_WHERE1_FETCH)
```

## 4. Projected Lookup Maps & Targeted Field Reads (`ADD_FIELDS`, `READ_BY_STRING_FIELDS_FETCH`)

```b4x
' Foreign-key map hydration (pgContacts.bas):
CategoriesObject.Initialize
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "categories", Main.PocketBaseURL, "categories")
db.SetSchemaFromDataModel(App.DataModels)
db.CLEAR_WHERE
db.ADD_ORDER_BY("name")
db.ADD_FIELDS(Array("id", "name"))
BANano.Await(db.SELECT_ALL)
Do While db.NextRow
    CategoriesObject.Put(db.GetString("id"), db.GetString("name"))
Loop

' Single projected record lookup by field (pgSignIn.bas):
Dim dbPerson As SDUIPocketBase
dbPerson.InitializeOnConnection(Me, Main.PocketBase, "bma_personnel", Main.PocketBaseURL, "bma_personnel")
dbPerson.SetSchemaFromDataModel(App.DataModels)
Dim person As Map = BANano.Await(dbPerson.READ_BY_STRING_FIELDS_FETCH("emailaddress", sEmail, Array("idnumber")))
```

## 5. Dashboard Counts, SQL Aggregates (`SELECT_RAW`) & PocketBase Views (`CREATE_VIEW` / `SELECT_VIEW`)

```b4x
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "contacts", Main.PocketBaseURL, "contacts")
db.SetSchemaFromDataModel(App.DataModels)
Dim totalContacts As Int = BANano.Await(db.COUNT_ALL)

' Custom SithasoDaisy5 PocketBase endpoint: POST ${baseURL}/api/rawselect
BANano.Await(db.SELECT_RAW("select gender, count(*) as records from contacts group by gender"))
Do While db.NextRow
    Dim sgender As String = db.GetString("gender")
    Dim srecords As String = db.GetString("records")
Loop
```

When using PocketBase SQL View collections (`pgDashboard.bas` pattern), verify auth state before creating/querying the view:

```b4x
If db.USER_ISVALID = False Then BANano.Await(db.ADMIN_AUTH_REFRESH)
Dim vnames As List = BANano.Await(db.GetViews(adminEmail, adminPassword))
Dim qry As String = $"select id, count(*) as records from bma_users where verified = true and programmeid = '${progID}'"$
Dim vname As String = $"verified_${progID}"$
If vnames.IndexOf(vname) = -1 Then BANano.Await(db.CREATE_VIEW(vname, qry))
BANano.Await(db.SELECT_VIEW(vname))
Dim records As Int = db.GetRecordsCount
```

## 6. Single-Record Read, Duplicate Check, CRUD & `*_FETCH` Variants

Both standard (`READ`, `CREATE`, `UPDATE`, `DELETE`) and direct Fetch (`CREATE_FETCH`, `UPDATE_FETCH`, `DELETE_FETCH`) flows prepare payloads identically:

```b4x
Dim rec As Map = BANano.Await(db.READ(sID))

db.PrepareRecord
db.SetField("id", sId)
db.SetField("name", sName)
db.SetField("color", sColor)

Select Case Mode
    Case "C"
        Dim existingID As String = BANano.Await(db.READ_ID_BY("name", sName))
        If existingID <> "" Then
            App.PageResume
            BANano.Await(App.ShowSwalErrorWait("Category Exists", "A matching Name already exists.", "Ok"))
            Return
        End If
        Dim nid As String = BANano.Await(db.CREATE)          ' or BANano.Await(db.CREATE_FETCH)
    Case "U"
        Dim nid As String = BANano.Await(db.UPDATE)          ' or BANano.Await(db.UPDATE_FETCH)
End Select

BANano.Await(db.DELETE(toDeleteID))                          ' or BANano.Await(db.DELETE_FETCH(toDeleteID))
```

## 7. Inline Foreign-Key Quick-Add (`cboCategory_append` pattern)

```b4x
Dim tblX As SDUIPocketBase
tblX.InitializeOnConnection(Me, Main.PocketBase, "provinces", Main.PocketBaseURL, "provinces")
tblX.SetSchemaFromDataModel(App.DataModels)
Dim aid As String = BANano.Await(tblX.READ_ID_BY("name", sname))
If aid = "" Then
    tblX.PrepareRecord
    tblX.SetField("id", tblX.NextID)
    tblX.SetField("name", sname)
    aid = BANano.Await(tblX.CREATE)
    If aid <> "" Then
        BANano.Await(LoadProvinces)
        BANano.Await(cboProvince.SetOptionsFromMap(ProvincesObject))
        cboProvince.Value = aid
    End If
Else
    cboProvince.Value = aid
End If
```

## 8. Dynamic Collection Provisioning (`SetSchemaFromDataModel1` + `Schema_CreateCollection`)

Used in `BMA_DESKTOP` (`modLMA.bas`) to stamp template schemas into per-partition collections:

```b4x
Dim dbCol As SDUIPocketBase
dbCol.InitializeOnConnection(Me, Main.PocketBase, "dyn", Main.PocketBaseURL, dynamicCollectionName)
dbCol.SetSchemaFromDataModel1("templateName", App.DataModels)
dbCol.SchemaAddIndex("beneficiarydate", True)
dbCol.SchemaAddIndex("idnumber,checkindate", False)
BANano.Await(dbCol.ADMIN_AUTH_WITH_PASSWORD(adminEmail, adminPassword))
BANano.Await(dbCol.Schema_CreateCollection(dynamicCollectionName, "base", Null))
```
