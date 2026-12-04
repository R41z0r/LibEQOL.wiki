# Multi Dropdown

Checkbox-style dropdown that allows multiple selections and shows a condensed summary underneath.


Required fields:
- `name`
- `kind = EditMode.SettingType.MultiDropdown`
- `default` (table – map of `value = true` or an array of selected values)
- `get(layoutName)` → selection table (map or array)
- `set(layoutName, selectionMap, layoutIndex)` **or** `setSelected(layoutName, value, isSelected, layoutIndex)`

Options:
- `values = { { text = "Option", value = "Key" }, ... }` (array or key/value table; plain strings/numbers are accepted)
- `options` (same shape as `values`) or `optionfunc(layoutName)` to supply a dynamic list
- `isSelected(layoutName, value, layoutIndex)` to override the selection lookup
- `setSelected(layoutName, value, isSelected, layoutIndex)` if you want to handle toggles individually instead of receiving a map
- `height` to force a scrollable menu
- `useOldStyle = true` to use the classic `WowStyle1DropdownTemplate` button style
- `customText = "..."` (alias `customDefaultText`) to set a custom placeholder when no value is selected. If omitted, the field is empty.
- `isEnabled(layoutName)` or `disabled(layoutName)` to toggle availability
- `isShown(layoutName)` or `hidden(layoutName)` to hide the row entirely (layout resizes)
- `tooltip = "..."` to show a GameTooltip on hover
- `hideSummary = true` to remove the summary line under the dropdown (reduces height)

Example:
```lua
{
    name = "Show Roles",
    kind = EditMode.SettingType.MultiDropdown,
    get = function() return MyDB.roles end,
    set = function(_, selection) MyDB.roles = selection end,
    default = { TANK = true, HEALER = true },
    values = {
        { text = "Tank", value = "TANK" },
        { text = "Healer", value = "HEALER" },
        { text = "DPS", value = "DPS" },
    },
}
```

Example GIF:
![Multi Dropdown example](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/widgets/multi-dropdown/example.gif)
