---
name: sd5-web-table
description: Build, configure, paginate, inline-edit, bulk-select, compute columns, total footers, export, and troubleshoot SDUI5Table grids in SithasoDaisy5 (B4J/BANano).
metadata:
  category: domain
  triggers: SDUI5Table, data table, AddDesignerColums, SetItemsPaginate, SetColumnComputeValue, UpdateColumnVisibility, SaveLastAccessedPage, AddColumn, ChangeRow, GetAllChecked, SetFooterTotalSumCountColumns, AddColumnSelect, SetComputeRowBackgroundColor
---

# SDUI5Table

Use this skill for configuring `SDUI5Table` columns, toolbars, inline editing (`ChangeRow`), bulk selection (`SelectAll` / `GetAllChecked` / `DeleteAll`), alpha/column choosers, computed row/column callbacks, dynamic row backgrounds, footer totals, pagination preservation, row CRUD events, and CSV/Excel/PDF exports in SithasoDaisy5 (`B4J`/`BANano`).

## Mandatory Table Lifecycle

Whether `SDUI5Table` is loaded from an Abstract Designer layout (`BANano.LoadLayout(App.PageView, "contactsview")` + `Private tbl As SDUI5Table 'ignore`) or created dynamically (`Initialize` + `ParentID` + `BANano.Await(tbl.AddComponent)`), setup follows one exact order:

1. **Configure table flags & toolbar**:
   - Properties: `Title`, `IsZebra`, `Pagination`, `ItemsPerPage`, `HasSearch`, `SelectAll`, `HasDeleteAll`, `HasAlphaChooser`, `AlphaChooserColumn`, `HasColumnChooser`, `HasEdit`, `HasClone`, `HasDelete`, and tooltip strings.
   - Custom toolbar actions & initial bulk state: `AddToolbarButtonIcon`, `AddToolbarActionButtonIcon`, `SetToolbarButtonToolTip`, `SetToolbarSelectAllChecked(False)`, `SetToolbarButtonBadge("deleteall", "0")`, `SetToolbarButtonEnable("deleteall", False)`.
2. **Add columns (`AddColumn*`) & per-column modifiers (`SetColumn*`)**:
   - Display columns (`AddColumn`, `AddColumnColor`, `AddColumnAvatarPlaceholder`, `AddColumnAvatarTitleSubTitle`, `AddColumnTitleSubTitle`, `AddColumnEmail`, `AddColumnBadge`, `AddColumnDate`, `AddColumnMoney`, `AddColumnThousand`, `AddColumnFileSize`, `AddColumnAction`, `AddColumnDropDownIcon`)
   - Inline-editable columns (`AddColumnTextBox`, `AddColumnCheckBox`, `AddColumnSelect`, `AddColumnDatePicker`, `AddColumnDialer`)
   - Modifiers (`SetColumnVisible`, `SetColumnHidden`, `SetColumnComputeValue`, `SetColumnComputeColor`, `SetComputeRowBackgroundColor`, `SetColumnLocale`, `SetColumnTextColor`)
3. **Run the required 3-step closing sequence**:
   1. `tbl.AddDesignerColums` *(exact framework method spelling)*
   2. `tbl.UpdateColumnVisibility`
   3. `tbl.MoveBackButton`
4. **Preload foreign-key lookup maps BEFORE binding**:
   - Populate `SetColumnOptions(colName, map)` for every `AddColumnSelect` column and lookup `Map`s (`CategoriesObject`) used by `SetColumnComputeValue` **before** calling `BANano.Await(tbl.SetItemsPaginate(rows))`.
5. **Compute footer totals & bind totals on page changes**:
   - `Dim summary As Map = tbl.SetFooterTotalSumCountColumns(tbl.Originals, Array("id", "salary"))`
   - `tbl.SetFooterColumn(tbl.FirstColumnName, $"Total (${summary.Get("rowcount")})"$)`.

```b4x
' Configure flags & custom toolbar button
tblLearners.Title = "Learners"
tblLearners.IsZebra = True
tblLearners.SelectAll = True
tblLearners.HasDeleteAll = True
tblLearners.HasAlphaChooser = True
tblLearners.AlphaChooserColumn = "lastname"
tblLearners.HasColumnChooser = True
tblLearners.AddToolbarButtonIcon("export_emails", "./assets/at.svg", App.COLOR_PRIMARY, App.COLOR_WHITE)
tblLearners.SetToolbarButtonToolTip("export_emails", "Extract Email Addresses", App.COLOR_PRIMARY, "left")

' Mix inline-editable, lookup select, computed & row-background callbacks
tblLearners.AddColumnTextBox("firstname", "First Name", False)
tblLearners.AddColumnSelect("provinceid", "Province", False, True, CreateMap())
tblLearners.AddColumnCheckBox("active", "Active", "success", False)
tblLearners.SetComputeRowBackgroundColor("ComputeRowColor")
tblLearners.AddDesignerColums
tblLearners.UpdateColumnVisibility
tblLearners.MoveBackButton

' Preload select options before SetItemsPaginate
BANano.Await(LoadProvinces)
tblLearners.SetColumnOptions("provinceid", ProvincesObject)
BANano.Await(db.SELECT_ALL_FETCH)
BANano.Await(tblLearners.SetItemsPaginate(db.result))

Dim summary As Map = tblLearners.SetFooterTotalSumCountColumns(tblLearners.Originals, Array("id", "salary"))
tblLearners.SetFooterColumn(tblLearners.FirstColumnName, $"Total (${App.UI.Thousands(summary.Get("rowcount"))})"$)
```

## Core Rules

- Use `SDUI5Table` properties (`IsZebra = True`) and `AddColumnBadge` / `SetColumnComputeColor` / `SetComputeRowBackgroundColor` instead of injecting raw HTML strings (`RULE-ANTI-001`, `RULE-PROP-001`).
- Always preserve the spelling `AddDesignerColums` (one `n`) — that is the actual `Sub` name in `SDUI5Table.bas`.
- Never bind thousands of unpaginated rows (`NEG-022`); use `BANano.Await(tbl.SetItemsPaginate(rows))`.
- For `AddColumnSelect`, populate values with `SetColumnOptions(colName, map)` before `SetItemsPaginate` — do **not** also attach `SetColumnComputeValue` to a select column.
- Wrap modal `EditRow` / `CloneRow` / `DeleteRow` with `tbl.SaveLastAccessedPage` before mutating and `BANano.Await(tbl.ShowLastAccessedPage)` after reloading.
- Strip synthetic computed/preview keys (e.g. `item.Remove("abbreviation")`, signature blobs) before persisting from `EditMode` or `ChangeRow`.
- Note v1 (`SDUITable` in `BMA_DESKTOP`) → v5 (`SDUI5Table`) signature updates:
  - `AddToolbarButtonIcon(btnID, "./assets/icon.svg", btnColor, iconColor)` takes **4 args** (SVG asset path per `RULE-ASSET-001`).
  - `SetToolbarButtonToolTip(btnID, tooltip, color, position)` takes **4 args**.
  - `SetFooterTotalSumCountColumns(DataSet, cols)` takes **2 args** (pass `tbl.Originals` or filtered `List`).
  - Alpha/column choosers are driven by `HasAlphaChooser`/`HasColumnChooser` + `SetItemsPaginate` (`SetAlphaChooser`/`SetColumnChooser` are private in SD5).

## References

- [SDUI5Table component API](../sithasodaisy5/components/SDUI5Table.md)
- [Column builders, row highlighting & computed callbacks](references/column-builders.md)
- [CRUD, inline editing, bulk actions, pagination, footers & export](references/crud-pagination-and-export.md)
- [Troubleshooting](references/troubleshooting.md)
- [Web PocketBase companion skill](../sd5-web-pocketbase/SKILL.md)
