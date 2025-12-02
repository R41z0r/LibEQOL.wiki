# Slider (Settings)

Numeric slider with optional formatter for the right-hand label.

Required:
- `key`, `name`
- `min`, `max`, `step`
- `default`, `get()`, `set(value)`

Options:
- `formatter(value)` → text for the right-hand label.
- `desc`, `searchtags`, `parent`, `parentCheck`.
- `notify` to call `Settings.NotifyUpdate(...)` on change.

Example:
```lua
SettingsLib:CreateSlider(cat, {
    key = "Opacity",
    name = "Opacity",
    min = 0.1,
    max = 1,
    step = 0.05,
    default = 1,
    get = function() return MyDB.opacity end,
    set = function(value) MyDB.opacity = value end,
    formatter = function(value) return string.format("%d%%", value * 100) end,
})
```
