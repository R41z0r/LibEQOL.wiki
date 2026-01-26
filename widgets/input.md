# Input

Plain text or numeric input row.

Required fields:
- `name`
- `kind = EditMode.SettingType.Input`
- `get(layoutName)` → string/number
- `set(layoutName, value)`

Options:
- `default` – fallback value if `get()` returns `nil`
- `numeric = true` – parse/emit numbers (commits on enter/focus lost)
- `formatter(value)` – format the display text
- `maxChars` – max input length
- `inputWidth` – fixed width (clamped to 170 or available space)
- `labelWidth` – fixed label width (default: 100)
- `inputHeight` – override input box height
- `readOnly = true` – lock edits but keep text selectable
- `selectAllOnFocus = true` – highlight text on focus
- `isEnabled(layoutName)` / `disabled(layoutName)`
- `isShown(layoutName)` / `hidden(layoutName)`
- `tooltip = "..."` – show a GameTooltip on hover

Example:
```lua
{
    name = "Export string",
    kind = EditMode.SettingType.Input,
    get = function() return MyDB.exportString end,
    set = function(_, value) MyDB.exportString = value end,
    readOnly = true,
    selectAllOnFocus = true,
}
```
