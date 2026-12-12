# Multi Dropdown

Checkbox-style dropdown that allows multiple selections and shows a condensed summary underneath.

The summary reads the selection map once per update. If you supply `isSelected`, the summary calls it for each option with a value. Keep that callback inexpensive.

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

## Submenus and menu sections

Available in LibEQOL `26` and later.

Set `group` on an option to place it in a submenu. An option without a group stays in the root menu. Use `menuSection` to separate consecutive sections within the same menu. A submenu shows a checkmark when any of its options are selected.

```lua
values = {
    { text = "Tank", value = "tank", group = "Party roles", menuSection = "support" },
    { text = "Healer", value = "healer", group = "Party roles", menuSection = "support" },
    { text = "Melee DPS", value = "melee", group = "Party roles", menuSection = "damage" },
    { text = "Ranged DPS", value = "ranged", group = "Party roles", menuSection = "damage" },
    { text = "Raid", value = "raid", group = "Content" },
    { text = "Outdoor", value = "outdoor", group = "Content" },
    { text = "Solo", value = "solo" },
}
```

![Multi-dropdown with Party roles submenu, two checked options and a section divider](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/widgets/multi-dropdown/grouped-menu.png)

Captured in the WoW Forever UI simulator.

Example GIF:
![Multi Dropdown example](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/widgets/multi-dropdown/example.gif)
