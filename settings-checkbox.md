# Checkbox (Settings)

Boolean toggle for the Blizzard Settings UI.

Required:
- `key`, `name` (or `text`)
- `prefix` **or** `variable` (or set a global prefix via `SetVariablePrefix`, deprecated).
- `default`, `get()`, `set(value)` (defaults to `false` when `default` is omitted).

Options:
- `desc` for tooltip text.
- `searchtags` to improve search.
- `parent` / `parentCheck` to gate visibility/enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `notify` to call `Settings.NotifyUpdate(...)` on change (true uses the setting’s variable, or pass a custom tag).
  - Tags are auto-prefixed with your current prefix.
- `parentSection`/`expandWith` to inherit visibility from an expandable section.

Example:
```lua
SettingsLib:CreateCheckbox(cat, {
    key = "ShowTitle",
    name = "Show title",
    default = true,
    get = function() return MyDB.showTitle end,
    set = function(value) MyDB.showTitle = value end,
    desc = "Toggle the title text.",
    prefix = "MyAddon_",
    notify = "MyAddon_ShowTitleChanged",
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.featureEnabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
