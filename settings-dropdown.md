# Dropdown (Settings)

Single-select dropdown for the Blizzard Settings UI.

Required:
- `key`, `name`
- `values`/`options` (array or key/value map) **or** `optionfunc()`
- `get()`, `set(value)`

Options:
- `varType` (defaults from the type of `default`).
- `desc`, `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `notify` to call `Settings.NotifyUpdate(...)` on change.
- For map-style `values`, you can pass `order = { "Key1", "Key2", ... }` alongside the data; any remaining entries are appended afterward.

Example (static list):
```lua
SettingsLib:CreateDropdown(cat, {
    key = "Profile",
    name = "Profile",
    default = "Default",
    values = { Default = "Default", Raid = "Raid", Solo = "Solo" },
    get = function() return MyDB.profile end,
    set = function(value) MyDB.profile = value end,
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
    parent = parentInitializer,
    parentCheck = function() return MyDB.enabled end,
})
```
