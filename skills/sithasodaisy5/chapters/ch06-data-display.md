# Chapter 6: Data Display, Rich Tables & Timelines (ch06-data-display.md)
## SithasoDaisy5 Web Application Layout Blueprint

This blueprint establishes patterns for displaying paginated data tables, computed columns, status badges, and row action preservation in SithasoDaisy5 (see [sd5-web-table](../../sd5-web-table/SKILL.md) and [SDUI5Table](../components/SDUI5Table.md)).

---

## 1. Paginated Data Table with Computed Columns & Status Badges

Mount `SDUI5Table` inside a full-width column, configure table options via properties (`IsZebra = True`, not `.Classes = "table-zebra"`, per `RULE-PROP-001`), add columns and computed callbacks, run the closing sequence (`AddDesignerColums`, `UpdateColumnVisibility`, `MoveBackButton`), and load paginated rows via `SetItemsPaginate`:

```b4j
Sub BuildTableCard(ParentContainer As SDUI5Container, Rows As List)
    Dim rowTable As SDUI5Row
    rowTable.Initialize(Me, "rowTable", "rowTable")
    rowTable.ParentID = ParentContainer.ID
    rowTable.Classes = "mb-8"
    BANano.Await(rowTable.AddComponent)

    Dim colTable As SDUI5Column
    colTable.Initialize(Me, "colTable", "colTable")
    colTable.ParentID = rowTable.ID
    colTable.Size = "12"
    BANano.Await(colTable.AddComponent)

    Dim tableData As SDUI5Table
    tableData.Initialize(Me, "tableData", "tableData")
    tableData.ParentID = colTable.ID
    tableData.Title = "Recent Transactions"
    tableData.IsZebra = True
    tableData.Pagination = True
    tableData.ItemsPerPage = "10"
    tableData.HasSearch = True
    tableData.HasColumnChooser = True
    tableData.HasEdit = True
    tableData.HasDelete = True
    BANano.Await(tableData.AddComponent)

    tableData.AddColumnAvatarPlaceholder("abbreviation", "", "40px", App.MASK_CIRCLE, "")
    tableData.SetColumnAvatarColor("abbreviation", True)
    tableData.SetColumnTextSize("abbreviation", "lg")
    tableData.SetColumnComputeValue("abbreviation", "ComputeValueAbbreviation")

    tableData.AddColumnTitleSubTitle("fullname", "Customer", "email")
    tableData.AddColumnBadge("status", "Status", "neutral")
    tableData.SetColumnComputeColor("status", "ComputeStatusColor")
    tableData.AddColumn("amount", "Amount")

    ' Required closing sequence after all columns
    tableData.AddDesignerColums
    tableData.UpdateColumnVisibility
    tableData.MoveBackButton

    BANano.Await(tableData.SetItemsPaginate(Rows))
End Sub
```

---

## 2. Dynamic Status Badge Colors & Computed Row Values (No Raw HTML)

Use `SDUI5Table` built-in column callbacks (`SetColumnComputeColor`, `SetColumnComputeValue`) rather than returning raw HTML strings (`RULE-ANTI-001`):

```b4j
Private Sub ComputeValueAbbreviation(item As Map) As Object   'ignore
    Return item.GetDefault("fullname", "")
End Sub

Private Sub ComputeStatusColor(item As Map) As String         'ignore
    Dim s As String = item.GetDefault("status", "")
    Select Case s.ToLowerCase
        Case "completed", "active", "paid"
            Return "success"
        Case "pending", "processing"
            Return "warning"
        Case "failed", "cancelled", "overdue"
            Return "error"
        Case Else
            Return "neutral"
    End Select
End Sub
```

---

## 3. Preserving Table Page on Row Edit / Delete

```b4j
Private Sub tableData_EditRow (Row As Int, item As Map)
    tableData.SaveLastAccessedPage
    ' Open modal, save record, reload data, then restore current page:
    ' BANano.Await(tableData.SetItemsPaginate(updatedRows))
    ' BANano.Await(tableData.ShowLastAccessedPage)
End Sub
```
