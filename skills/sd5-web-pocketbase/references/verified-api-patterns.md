# Verified PocketBase API Patterns (`SDUIPocketBase`)

Patterns below are verified against `SDUIPocketBase.bas`, `SDUI5App.bas`, and the external BANano demo at `C:\b4j\workspace\AddressBookPocketBase\B4J` (`AddressBookPocketBase.b4j`, `pgIndex.bas`, `pgDashboard.bas`, `pgCategories.bas`, `pgProvinces.bas`, `pgContacts.bas`).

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
    App.AddDataModel("provinces", "id", False)
    App.AddDataModelStrings("provinces", Array("id", "name"))
    App.AddDataModel("contacts", "id", False)
    App.AddDataModelStrings("contacts", Array("id", "fullname", "letter", "mobile", "telephone", "emailaddress", "category", "gender", "streetaddress1", "streetaddress2", "city", "state", "province", "postalcode"))
End Sub
```

## 2. Select List (`SELECT_ALL` + `CLEAR_WHERE` + `ADD_ORDER_BY`)

```b4x
Dim db As SDUIPocketBase
db.InitializeOnConnection(Me, Main.PocketBase, "categories", Main.PocketBaseURL, "categories")
db.SetSchemaFromDataModel(App.DataModels)
db.CLEAR_WHERE
db.ADD_ORDER_BY("name")
BANano.Await(db.SELECT_ALL)
BANano.Await(tblCategories.SetItemsPaginate(db.result))
```

## 3. Projected Lookup Map (`ADD_FIELDS` + `NextRow` + `GetString`)

For foreign-key dropdowns and table computed columns (`pgContacts.bas` `LoadCategories` / `LoadProvinces`):

```b4x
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
```

## 4. Dashboard Counts & SQL Aggregates (`COUNT_ALL`, `SELECT_RAW`)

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

## 5. Single-Record Read, Duplicate Check, Save, and Delete

```b4x
' Read one record by ID:
Dim rec As Map = BANano.Await(db.READ(sID))

' Prepare Create / Update payload:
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
        Dim nid As String = BANano.Await(db.CREATE)
    Case "U"
        Dim nid As String = BANano.Await(db.UPDATE)
End Select

' Delete by ID:
BANano.Await(db.DELETE(toDeleteID))
```

## 6. Inline Foreign-Key Quick-Add (`cboCategory_append` pattern)

When an `SDUI5Select` append button adds a missing foreign-key row without leaving the modal:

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
