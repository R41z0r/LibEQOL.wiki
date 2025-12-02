# Dropdown (Settings)

Single-select dropdown for the Blizzard Settings UI.

Required:
- `key`, `name`
- `values`/`options` (array or key/value map) **or** `optionfunc()`
- `get()`, `set(value)`

Options:
- `varType` (defaults from the type of `default`).
- `desc`, `searchtags`, `parent`, `parentCheck`.
- `notify` to call `Settings.NotifyUpdate(...)` on change.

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
})
```
