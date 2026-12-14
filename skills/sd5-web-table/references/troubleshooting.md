# SDUI5Table Troubleshooting

## 1. Missing Edit / Delete / Clone Buttons or Broken Column Chooser Order

- **Cause:** Omitted `tbl.AddDesignerColums`, `tbl.UpdateColumnVisibility`, or `tbl.MoveBackButton` after adding columns.
- **Fix:** Call all three in order at the end of `Build*Table`, keeping the exact framework spelling `AddDesignerColums` (one `n`).

## 2. `AddColumnSelect` Shows Empty Options or Raw IDs

- **Cause:** `SetColumnOptions(colName, map)` was called *after* `SetItemsPaginate`, or `SetColumnComputeValue` was attached to a select column.
- **Fix (`pgbeneficiary.bas` pattern):** Populate select lookup maps first, call `tbl.SetColumnOptions(colName, map)` before `SetItemsPaginate`, and avoid `SetColumnComputeValue` on `AddColumnSelect` columns.

## 3. Computed Columns Render Blank Values

- **Cause:** Lookup maps (`CategoriesObject`, `ProvincesObject`) loaded after `SetItemsPaginate`, or the `SetColumnComputeValue(colName, subName)` callback signature lacks `'ignore` or mismatches `colName`.
- **Fix:** `BANano.Await` lookup loaders before `SetItemsPaginate`, and define `Private Sub ComputeValueX(item As Map) As String 'ignore`.

## 4. Porting `SDUITable` v1 (`BMA_DESKTOP`) Code Fails to Compile in `SDUI5Table`

- **Check these 4 v1 → v5 API differences:**
  1. `AddToolbarButtonIcon` / `AddToolbarActionButtonIcon`: pass **4 arguments** `(btnID, iconPath, btnColor, iconColor)` instead of 3, using `./assets/*.svg` icon paths (`RULE-ASSET-001`).
  2. `SetToolbarButtonToolTip`: pass **4 arguments** `(btnID, tooltip, color, position)` — remove the 5th boolean argument.
  3. `SetFooterTotalSumCountColumns(DataSet, cols)`: pass **2 arguments** `(tbl.Originals, cols)` or `(filteredList, cols)`; there is no `SetFooterTotalSumCountColumnsOf` in `SDUI5Table`.
  4. `SetAlphaChooser` and `SetColumnChooser` are private in `SDUI5Table`; set `HasAlphaChooser = True` / `AlphaChooserColumn` / `HasColumnChooser = True` before `SetItemsPaginate` instead.

## 5. Footer Totals Disappear on `PrevPage`, `NextPage`, or `AlphaClick`

- **Fix:** Re-apply `tbl.SetFooterColumn(tbl.FirstColumnName, ...)` in `PrevPage` and `NextPage`, and recompute `tbl.SetFooterTotalSumCountColumns(filtered, cols)` inside `AlphaClick` and `ChangeRow`.

## 6. Table Jumps Back to Page 1 After Edit / Delete

- **Fix:** Call `tbl.SaveLastAccessedPage` in `EditRow`, `CloneRow`, and `DeleteRow`, then call `BANano.Await(tbl.ShowLastAccessedPage)` right after reloading rows.

## 7. `ChangeRow` or `EditMode` Sends Extra Non-Column Fields to PocketBase

- **Fix:** Clone the row (`Dim rec As Map = BANano.DeepClone(item)`), remove synthetic/preview keys (e.g. `rec.Remove("abbreviation")`, signature fields), then pass `rec` to `db.SetRecord(rec)` + `db.GetAffectedID` + `db.UPDATE_PER_FIELD`.
