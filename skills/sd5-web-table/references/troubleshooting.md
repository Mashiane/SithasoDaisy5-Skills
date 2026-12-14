# SDUI5Table Troubleshooting

## 1. Missing Edit / Delete / Clone Buttons or Broken Column Chooser Order

- **Cause:** Omitted `tbl.AddDesignerColums`, `tbl.UpdateColumnVisibility`, or `tbl.MoveBackButton` after adding columns.
- **Fix:** Call all three in order at the end of `Build*Table`:
  ```b4x
  tbl.AddDesignerColums
  tbl.UpdateColumnVisibility
  tbl.MoveBackButton
  ```
- Keep the exact spelling `AddDesignerColums` (one `n`), matching `SDUI5Table.bas`.

## 2. Computed Columns Render Blank Values

- **Cause:** Lookup maps (`CategoriesObject`, `ProvincesObject`) were loaded *after* `SetItemsPaginate`, or the `SetColumnComputeValue(colName, subName)` callback sub name doesn't exist or isn't `'ignore`-annotated.
- **Fix:** `BANano.Await` lookup loaders before `SetItemsPaginate`, verify the callback signature `Private Sub ComputeValueX(item As Map) As String 'ignore`, and ensure `colName` matches the `AddColumn*` key.

## 3. Table Jumps Back to Page 1 After Edit / Delete

- **Cause:** `SetItemsPaginate` resets `iCurrentPage = 1`.
- **Fix:** Call `tbl.SaveLastAccessedPage` in `EditRow`, `CloneRow`, and `DeleteRow`, then call `BANano.Await(tbl.ShowLastAccessedPage)` right after reloading rows.

## 4. Synthetic Computed Column Pollutes Modal Edit Payload

- **Cause:** A synthetic column such as `abbreviation` (used only for avatar rendering) exists on the row `Map` passed to `EditRow`/`CloneRow`.
- **Fix:** `item.Remove("abbreviation")` when hydrating `EditMode` / `CloneMode`, and recompute display previews (`App.UI.GetAbbreviations(sFullname)`) cleanly.

## 5. Refresh Keeps Stale Sort Order or Column Hiding

- **Fix:** Inside `tbl*_Refresh`, clear saved sort order (`BANano.SetLocalStorage2("<collection>_order", "")`), re-run `Mount*(False)`, and call `BANano.Await(tbl.RefreshColumnVisibility)`.
