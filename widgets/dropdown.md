# Dropdown

Single-select dropdown (radio buttons or custom generator). For multi-select menus with a summary line, use [Multi Dropdown](multi-dropdown).

Required fields:
- `name`
- `kind = EditMode.SettingType.Dropdown`
- `default` (value)
- `get(layoutName)` → value
- `set(layoutName, value)`

Options:
- `values = { { text = "Option", isRadio = true? }, ... }` (selection value is always `text`; `value` fields are ignored)
- `generator(owner, rootDescription, data)` for fully custom menus
- `height` to force a scrollable menu
- `useOldStyle = true` to use the classic `WowStyle1DropdownTemplate` instead of the modern Settings dropdown
- `isEnabled(layoutName)` or `disabled(layoutName)`
- `isShown(layoutName)` or `hidden(layoutName)` to hide the row entirely (layout resizes)
- `tooltip = "..."` to show a GameTooltip on hover

Note: if you need a stored value that differs from the label, use a `generator` to build the menu yourself.


Example (radio list):
```lua
{
    name = "Direction",
    kind = EditMode.SettingType.Dropdown,
    default = "UP",
    values = {
        { text = "Up", isRadio = true },
        { text = "Down", isRadio = true },
        { text = "Left", isRadio = true },
        { text = "Right", isRadio = true },
    },
    get = function(layout) return MyDB[layout].direction end,
    set = function(layout, value) MyDB[layout].direction = value end,
}
```

Example GIF:
![Dropdown example](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOLWiki/assets/widgets/dropdown/example.gif)
