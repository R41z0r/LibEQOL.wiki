# Color Overrides panel

Displays a list of color pickers with optional defaults and reset support. Uses the `LibEQOL_ColorOverridesPanelNoHead` template.

Required:
- `entries` – array of `{ key, label? }` (label falls back to `key`; `name` is ignored).
- `getColor(key)` → `r, g, b[, a]` (alpha optional).
- `setColor(key, r, g, b[, a])` to persist.
- Optional ColorMixin helpers: `getColorMixin(key)` and/or `setColorMixin(key, CreateColor(...))`; `getDefaultColorMixin(key)` for reset. These take/return a `ColorMixin` (or `{ r, g, b, a }`). When provided, they are preferred over the numeric callbacks; numeric callbacks remain supported.

Options:
- `getDefaultColor(key)` → `r, g, b[, a]` for the reset target.
- `parent`/`parentCheck` to gate visibility or enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `colorizeLabel = true` (alias `colorizeText`) to tint the row label with the current swatch color instead of the default font color.
- `hasOpacity = true` to show the alpha slider and pass alpha through to `getColor`/`setColor`/`getDefaultColor` (works with numeric or ColorMixin callbacks). Defaults to off.
- `parentSection`/`expandWith` to inherit visibility from an expandable section.
- Layout: `rowHeight` (default 20), `spacing` (default 10), `basePadding` (default 0), `height` (force a fixed height), `minHeight` (floor the auto height). Rows are measured dynamically from the number of entries.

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

Example (ColorMixin + alpha):
```lua
local colors = {
    TITLE = CreateColor(0.2, 0.6, 1.0, 0.9),
    BACKGROUND = CreateColor(0.05, 0.05, 0.05, 0.75),
}

SettingsLib:CreateColorOverrides(category, {
    entries = {
        { key = "TITLE", label = "Title" },
        { key = "BACKGROUND", label = "Background" },
    },
    getColorMixin = function(key)
        return colors[key] -- ColorMixin
    end,
    -- Numeric setter; mix and match is allowed. Alpha only when hasOpacity = true.
    setColor = function(key, r, g, b, a)
        colors[key] = CreateColor(r, g, b, a or 1)
    end,
    getDefaultColorMixin = function(key)
        if key == "TITLE" then
            return CreateColor(0.1, 0.4, 0.9, 1)
        end
        return CreateColor(0, 0, 0, 0.5)
    end,
    hasOpacity = true,
    colorizeLabel = true,
})
```
