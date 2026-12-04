# Dropdown + Color

Dropdown row with a color swatch.

Required fields:
- `name`
- `kind = EditMode.SettingType.DropdownColor`
- `default` (dropdown value)
- `get(layoutName)` / `set(layoutName, value)` for the dropdown selection
- Color accessors (table `{ r, g, b, a? }`):
  - `colorGet(layoutName)` – return the current color table
  - `colorSet(layoutName, color)` or `setColor(layoutName, color)` – callback to apply/save the provided color table

Options:
- `values` or `generator` (same as plain dropdown; `value` is used when present, otherwise `text`)
- `height` for scrollable menus
- `useOldStyle = true` to use the classic `WowStyle1DropdownTemplate` button style
- `hasOpacity = true` to allow alpha
- `isEnabled(layoutName)` or `disabled(layoutName)`
- `tooltip = "..."` to show a GameTooltip on hover
- `isShown(layoutName)` or `hidden(layoutName)` to hide the row entirely (layout resizes)


For the standard radio menu, keep each stored value equal to its option text so the selected state can match. Use a custom generator for different labels and stored keys.

Example:
```lua
{
    name = "Bar texture",
    kind = EditMode.SettingType.DropdownColor,
    default = "Default",
    values = {
        { text = "Default" },
        { text = "Smooth" },
        { text = "Flat" },
    },
    get = function(layout) return MyDB[layout].texture end,
    set = function(layout, value) MyDB[layout].texture = value end,
    colorGet = function(layout) return MyDB[layout].textureColor end,
    colorSet = function(layout, color) MyDB[layout].textureColor = color end,
    hasOpacity = true,
}
```

Example GIF:
![Dropdown + Color example](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/widgets/dropdown-color/example.gif)
