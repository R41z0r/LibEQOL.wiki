# Slider (Settings)

Numeric slider with optional formatter for the right-hand label.

Required:
- `key`, `name` (or `text`)
- `prefix` **or** `variable` (or set a global prefix via `SetVariablePrefix`, deprecated).
- `min`, `max`, `step` (defaults: `min = 0`, `max = 1`, `step = 1`).
- `default`, `get()`, `set(value)` (`default` falls back to `min` or `0`).

Options:
- `formatter(value)` → text for the right-hand label.
- `desc`, `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `notify` to call `Settings.NotifyUpdate(...)` on change.
  - Tags are auto-prefixed with your current prefix.
- `parentSection`/`expandWith` to inherit visibility from an expandable section.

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
    prefix = "MyAddon_",
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
