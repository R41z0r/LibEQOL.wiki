# Color Overrides panel

Displays a list of color pickers with optional defaults and reset support. Uses the `LibEQOL_ColorOverridesPanelNoHead` template.

Required:
- `entries` – array of `{ key, label? }` (label falls back to `key`; `name` is ignored).
- `getColor(key)` → `r, g, b[, a]` (alpha optional).
- `setColor(key, r, g, b[, a])` to persist.

Options:
- `getDefaultColor(key)` → `r, g, b[, a]` for the reset target.
- `parent`/`parentCheck` to gate visibility or enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `colorizeLabel = true` (alias `colorizeText`) to tint the row label with the current swatch color instead of the default font color.
- `hasOpacity = true` to show the alpha slider and pass alpha through to `getColor`/`setColor`/`getDefaultColor`. Defaults to off. `ColorMixin` is still unsupported; use separate return values.
- `parentSection`/`expandWith` to inherit visibility from an expandable section.
- Layout: `rowHeight` (default 20), `spacing` (default 10), `basePadding` (default 16), `height` (force a fixed height), `minHeight` (floor the auto height). Rows are measured dynamically from the number of entries.

Example:
```lua
local colors = {
    BACKGROUND = { r = 0.1, g = 0.1, b = 0.1, a = 0.8 },
    BORDER = { r = 0.8, g = 0.8, b = 0.8, a = 1 },
}

SettingsLib:CreateColorOverrides(category, {
    entries = {
        { key = "BACKGROUND", label = "Background" },
        { key = "BORDER", label = "Border" },
    },
    getColor = function(key)
        local c = colors[key]
        return c and c.r or 1, c and c.g or 1, c and c.b or 1, c and c.a or 1
    end,
    setColor = function(key, r, g, b, a)
        colors[key] = { r = r, g = g, b = b, a = a or 1 }
    end,
    getDefaultColor = function(key)
        if key == "BACKGROUND" then
            return 0, 0, 0, 0.5
        end
    end,
    hasOpacity = true, -- show alpha slider and pass alpha through callbacks
    colorizeLabel = true, -- tint the text with the chosen color
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
