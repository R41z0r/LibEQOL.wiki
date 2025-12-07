# Color Overrides panel

Displays a list of color pickers with optional defaults and reset support. Uses the `LibEQOL_ColorOverridesPanelNoHead` template.

Required:
- `entries` – array of `{ key, name?, desc? }`.
- `getColor(entry)` → `{ r, g, b, a? }` for the entry key.
- `setColor(entry, color)` to persist.

Options:
- `getDefaultColor(entry)` to provide a reset target.
- `parent`/`parentCheck` to gate visibility or enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `colorizeLabel = true` (alias `colorizeText`) to tint the row label with the current swatch color instead of the default font color.

Example:
```lua
local colors = {
    BACKGROUND = { r = 0.1, g = 0.1, b = 0.1 },
    BORDER = { r = 0.8, g = 0.8, b = 0.8 },
}

SettingsLib:CreateColorOverrides(category, {
    entries = {
        { key = "BACKGROUND", name = "Background" },
        { key = "BORDER", name = "Border" },
    },
    getColor = function(entry) return colors[entry.key] end,
    setColor = function(entry, color) colors[entry.key] = color end,
    getDefaultColor = function(entry)
        return entry.key == "BACKGROUND" and { r = 0, g = 0, b = 0 } or nil
    end,
    colorizeLabel = true, -- tint the text with the chosen color
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
