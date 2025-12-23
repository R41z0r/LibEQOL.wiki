# Dropdown (Settings)

Single-select dropdown for the Blizzard Settings UI.

Required:
- `key`, `name` (or `text`)
- `prefix` **or** `variable` (or set a global prefix via `SetVariablePrefix`, deprecated).
- `values`/`options` (array or key/value map) **or** `optionfunc()`
- `get()`, `set(value)`; `default` is optional (used for reset tracking and varType inference).

Options:
- `varType` (defaults from the type of `default`: number → `Number`, boolean → `Boolean`, else `String`).
- `desc`, `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `customText` / `customDefaultText` to override the placeholder when no value is selected (defaults to empty to avoid “Custom”).
- For long lists, use `CreateScrollDropdown` which supports `height`/`menuHeight` scrolling.
- `notify` to call `Settings.NotifyUpdate(...)` on change.
  - Tags are auto-prefixed with your current prefix.
- `parentSection`/`expandWith` to inherit visibility from an expandable section.
- For map-style `values`, you can pass `order = { "Key1", "Key2", ... }` alongside the data; any remaining entries are appended afterward.
- Per-option tooltip and flags: when a `values` entry is a table, `tooltip` (or `desc`/`description`) is shown as a subtooltip in the control tooltip. Fields like `disabled`, `warning`, `recommend`, and `onEnter` are forwarded as well.

Example (static list):
```lua
SettingsLib:CreateDropdown(cat, {
    key = "Profile",
    name = "Profile",
    default = "Default",
    values = { Default = "Default", Raid = "Raid", Solo = "Solo" },
    get = function() return MyDB.profile end,
    set = function(value) MyDB.profile = value end,
    prefix = "MyAddon_",
    notify = true, -- uses the setting variable as tag
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```

Example (dynamic list):
```lua
SettingsLib:CreateDropdown(cat, {
    key = "Theme",
    name = "Theme",
    optionfunc = function()
        return { Light = "Light", Dark = "Dark", Neon = "Neon" }
    end,
    get = function() return MyDB.theme end,
    set = function(value) MyDB.theme = value end,
    prefix = "MyAddon_",
    parent = parentInitializer,
    parentCheck = function() return MyDB.enabled end,
})
```
