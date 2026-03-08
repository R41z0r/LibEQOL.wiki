# Dropdown

Single-select dropdown (radio buttons or custom generator). For multi-select menus with a summary line, use [Multi Dropdown](multi-dropdown).

Required fields:
- `name`
- `kind = EditMode.SettingType.Dropdown`
- `default` (value)
- `get(layoutName)` → value
- `set(layoutName, value)`

Options:
- `values = { { text = "Option", value = "storedValue" }, ... }` (uses `value` when present, otherwise `text`)
- `generator(owner, rootDescription, data)` for fully custom menus
- `height` to force a scrollable menu
- `useOldStyle = true` to use the classic `WowStyle1DropdownTemplate` instead of the modern Settings dropdown
- `previewFont` / `fontPreview` to render option text in a preview font:
  - `true` → use option `value` (fallback `text`) as font path
  - `"fieldName"` → use that field from each option table
  - `function(option, layoutName, layoutIndex, data)` → return `fontPath[, fontSize, fontFlags]`
- `previewTexture` / `texturePreview` to render option rows with a texture background:
  - `true` → use option `value` (fallback `text`) as texture path
  - `"fieldName"` → use that field from each option table
  - `function(option, layoutName, layoutIndex, data)` → return texture path
- Optional per-option overrides: `previewFont`, `previewFontSize`, `previewFontFlags`, `previewTexture`, `previewTextureAlpha`
- Preview options work for both `values` and `generator`.
- For `generator`, pass option metadata as the 4th argument so preview resolvers can read it:
  - `rootDescription:CreateCheckbox(label, isSelected, setSelected, { value = fontPath })`
  - `rootDescription:CreateRadio(label, isSelected, setSelected, { value = texturePath })`
- `isEnabled(layoutName)` or `disabled(layoutName)`
- `isShown(layoutName)` or `hidden(layoutName)` to hide the row entirely (layout resizes)
- `tooltip = "..."` to show a GameTooltip on hover

Example (radio list):
```lua
{
    name = "Direction",
    kind = EditMode.SettingType.Dropdown,
    default = "UP",
    values = {
        { text = "Up", value = "UP" },
        { text = "Down", value = "DOWN" },
        { text = "Left", value = "LEFT" },
        { text = "Right", value = "RIGHT" },
    },
    get = function(layout) return MyDB[layout].direction end,
    set = function(layout, value) MyDB[layout].direction = value end,
}
```

Example (font preview):
```lua
{
    name = "Font",
    kind = EditMode.SettingType.Dropdown,
    default = "Interface\\AddOns\\MyAddon\\Media\\Font.ttf",
    values = {
        { text = "Body", value = "Interface\\AddOns\\MyAddon\\Media\\Body.ttf" },
        { text = "Title", value = "Interface\\AddOns\\MyAddon\\Media\\Title.ttf" },
    },
    previewFont = true,
    get = function(layout) return MyDB[layout].font end,
    set = function(layout, value) MyDB[layout].font = value end,
}
```

Example GIF:
![Dropdown example](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/widgets/dropdown/example.gif)
