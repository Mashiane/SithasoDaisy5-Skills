---
name: sd5-web-table
description: Build, configure, paginate, compute columns, export, and troubleshoot SDUI5Table grids in SithasoDaisy5 (B4J/BANano).
metadata:
  category: domain
  triggers: SDUI5Table, data table, AddDesignerColums, SetItemsPaginate, SetColumnComputeValue, UpdateColumnVisibility, SaveLastAccessedPage, AddColumn
---

# SDUI5Table

Use this skill for configuring `SDUI5Table` columns, toolbars, alpha/column choosers, computed callbacks, foreign-key display resolution, pagination preservation, row CRUD events, and exports in SithasoDaisy5 (`B4J`/`BANano`).

## Mandatory Table Lifecycle

Whether `SDUI5Table` is loaded from an Abstract Designer layout (`BANano.LoadLayout(App.PageView, "contactsview")` + `Private tbl As SDUI5Table 'ignore`) or created dynamically (`Initialize` + `ParentID` + `BANano.Await(tbl.AddComponent)`), column setup follows one exact order:

1. **Configure table flags & tooltips**: `Title`, `IsZebra`, `Pagination`, `ItemsPerPage`, `HasSearch`, `HasAlphaChooser`, `AlphaChooserColumn`, `HasColumnChooser`, `HasEdit`, `HasClone`, `HasDelete`, and tooltip strings.
2. **Add columns (`AddColumn*`) & per-column modifiers (`SetColumn*`)**:
   - Define display/hidden columns (`AddColumn`, `AddColumnColor`, `AddColumnAvatarPlaceholder`, `AddColumnTitleSubTitle`, `AddColumnEmail`, `AddColumnBadge`, `SetColumnHidden`, `SetColumnComputeValue`, `SetColumnComputeColor`).
3. **Run the required 3-step closing sequence**:
   1. `tbl.AddDesignerColums` *(exact framework method spelling)*
   2. `tbl.UpdateColumnVisibility`
   3. `tbl.MoveBackButton`
4. **Preload foreign-key lookup maps (if using `SetColumnComputeValue`)**, then bind rows with `BANano.Await(tbl.SetItemsPaginate(rows))` — never unbounded raw lists without pagination.

```b4x
' 1. Configure table & actions (after LoadLayout or AddComponent)
tblContacts.Title = "Contacts"
tblContacts.HasAlphaChooser = True
tblContacts.AlphaChooserColumn = "fullname"
tblContacts.HasColumnChooser = True
tblContacts.HasEdit = True
tblContacts.HasClone = True
tblContacts.HasDelete = True

' 2. Columns & computed callbacks
tblContacts.AddColumnAvatarPlaceholder("abbreviation", "", "40px", App.MASK_CIRCLE, "")
tblContacts.SetColumnAvatarColor("abbreviation", True)
tblContacts.SetColumnTextSize("abbreviation", "lg")
tblContacts.SetColumnComputeValue("abbreviation", "ComputeValueAbbreviation")
tblContacts.AddColumnTitleSubTitle("fullname", "Full Name", "mobile")
tblContacts.AddColumn("category", "Category")
tblContacts.SetColumnComputeValue("category", "ComputeValueCategory")
tblContacts.AddColumn("telephone", "Telephone")
tblContacts.SetColumnHidden("telephone")

' 3. Required closing sequence
tblContacts.AddDesignerColums
tblContacts.UpdateColumnVisibility
tblContacts.MoveBackButton

' 4. Load lookup maps before binding paginated rows
BANano.Await(LoadCategories)
BANano.Await(db.SELECT_ALL)
BANano.Await(tblContacts.SetItemsPaginate(db.result))
```

## Core Rules

- Use `SDUI5Table` properties (`IsZebra = True`) and `AddColumnBadge` / `SetColumnComputeColor` instead of injecting raw HTML strings (`RULE-ANTI-001`, `RULE-PROP-001`).
- Always preserve the spelling `AddDesignerColums` (one `n`) — that is the actual `Sub` name in `SDUI5Table.bas`.
- Never bind thousands of unpaginated rows (`NEG-022`); use `BANano.Await(tbl.SetItemsPaginate(rows))`.
- Wrap `EditRow` / `CloneRow` / `DeleteRow` with `tbl.SaveLastAccessedPage` before mutating and `BANano.Await(tbl.ShowLastAccessedPage)` after reloading.
- Strip synthetic computed-only keys (e.g. `item.Remove("abbreviation")`) before reading record fields into an edit/clone modal if the modal maintains its own preview state.

## References

- [SDUI5Table component API](../sithasodaisy5/components/SDUI5Table.md)
- [Column builders and computed callbacks](references/column-builders.md)
- [CRUD, pagination, refresh, and export](references/crud-pagination-and-export.md)
- [Troubleshooting](references/troubleshooting.md)
- [Web PocketBase companion skill](../sd5-web-pocketbase/SKILL.md)
