# Multi Dropdown (Settings)

Checkbox-style dropdown with a summary line underneath. Uses the `LibEQOL_MultiDropdownTemplate` mixin.

Required:
- `key`, `name` (or `text`)
- `prefix` **or** `variable` (or set a global prefix via `SetVariablePrefix`, deprecated).
- One of `values`/`options` (array or key/value map)
- Selection access via `getSelection|get` (map or array) **or** `isSelected`/`setSelected` callbacks.

Options:
- `optionfunc()` to return the values list dynamically.
- `setSelection(selectionMapOrArray)` if you want to receive the whole selection at once.
- `summary(selectionMap, selectedLabels)` to override the summary text.
- `hideSummary = true` to remove the summary line.
- `height` (alias `menuHeight`) to force a scrollable menu for long lists.
- `customText = "..."` (alias `customDefaultText`) to set a custom placeholder when no value is selected. If omitted, the field is empty.
- `label` to override the row label text.
- `defaultSelection` (map or array) to define the reset target; defaults to “empty selection” when omitted (reset uses this).
- `order = { "KEY1", "KEY2", ... }` on map-style `values`; any keys not listed appear afterward.
- `callback(option)` fires after toggling an option (receives the option table/value).
- Standard fields: `searchtags`, `parent`, `parentCheck`, `isEnabled`, `parentSection`/`expandWith`.

Example:
```lua
SettingsLib:CreateMultiDropdown(category, {
    key = "Roles",
    name = "Roles",
    values = {
        { text = "Tank", value = "TANK" },
        { text = "Healer", value = "HEALER" },
        { text = "DPS", value = "DPS" },
    },
    getSelection = function() return MyDB.roles end, -- map or array
    setSelection = function(selection) MyDB.roles = selection end,
    summary = function(selectionMap, labels)
        return #labels == 3 and "All roles" or table.concat(labels, ", ")
    end,
    prefix = "MyAddon_",
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
