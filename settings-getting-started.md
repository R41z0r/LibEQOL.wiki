# Getting started (Settings Mode)

Minimal flow to add a Settings category with a few rows.

## 1) Load the library
```lua
local SettingsLib = LibStub("LibEQOLSettingsMode-1.0")
local PREFIX = "MyAddon_" -- required: pass prefix or variable per control (SetVariablePrefix is deprecated)
-- Deprecated: SetVariablePrefix("MyAddon_") still works for now, but will be removed.
-- Prefer passing prefix = "MyAddon_" (or variable) per control.
-- Optional: badge resolver (deprecated global API). Prefer SetNewTagResolverForPrefix(prefix, resolver).
-- SettingsLib:SetNewTagResolver(function(idOrVar)
--     return MyAddonNewFlags[idOrVar] == true
-- end)
-- optional: mark downstream listeners when a setting changes
-- SettingsLib:AttachNotify(settingOrInitializer, "MyTag")
```

## 2) Create a category
```lua
local rootCategory = SettingsLib:CreateRootCategory("My AddOn")
-- or SettingsLib:CreateCategory(parentCategory, "Subsection")
```

## 3) Add controls
```lua
-- Boolean
SettingsLib:CreateCheckbox(rootCategory, {
    key = "ShowTitle",
    name = "Show title",
    default = true,
    get = function() return MyDB.showTitle end,
    set = function(value) MyDB.showTitle = value end,
    desc = "Toggle the title text on your frame.",
    prefix = PREFIX,
})

-- Slider
SettingsLib:CreateSlider(rootCategory, {
    key = "Scale",
    name = "Scale",
    min = 0.5,
    max = 2,
    step = 0.05,
    default = 1,
    get = function() return MyDB.scale end,
    set = function(value) MyDB.scale = value end,
    formatter = function(value) return string.format("%.2fx", value) end,
    prefix = PREFIX,
})

-- Multi dropdown (checkbox menu)
SettingsLib:CreateMultiDropdown(rootCategory, {
    key = "Roles",
    name = "Roles",
    values = {
        { text = "Tank", value = "TANK" },
        { text = "Healer", value = "HEALER" },
        { text = "DPS", value = "DPS" },
    },
    getSelection = function()
        return MyDB.roles -- table map or array is accepted
    end,
    setSelection = function(selection)
        MyDB.roles = selection
    end,
    prefix = PREFIX,
})

-- Sound dropdown with preview
SettingsLib:CreateSoundDropdown(rootCategory, {
    key = "Sound",
    name = "Alert sound",
    values = { "RaidWarning", "ReadyCheck", 567482 }, -- string or numeric IDs
    get = function() return MyDB.sound end,
    set = function(value) MyDB.sound = value end,
    playbackChannel = "Master",
    prefix = PREFIX,
})
```

## 4) Optional helpers
- Gate a row behind another initializer: pass `parent = otherInitializer` or `parentCheck = function() return condition end`.
- Disable modification without a parent: pass `isEnabled = function() return condition end` (uses `AddModifyPredicate`; ignored when `parentCheck` is set).
- Add search tags with `searchtags = { "combat", "alert" }`.
- Use `desc` to show hover tooltip text on controls.

Example: only show/enable the sound picker when alerts are enabled:
```lua
local alerts = SettingsLib:CreateCheckbox(rootCategory, {
    key = "AlertsEnabled",
    name = "Enable alerts",
    default = true,
    get = function() return MyDB.alertsEnabled end,
    set = function(v) MyDB.alertsEnabled = v end,
    prefix = PREFIX,
})

SettingsLib:CreateSoundDropdown(rootCategory, {
    key = "AlertSound",
    name = "Alert sound",
    values = { "ReadyCheck", "RaidWarning" },
    get = function() return MyDB.sound end,
    set = function(v) MyDB.sound = v end,
    prefix = PREFIX,
    parent = alerts,                               -- hide/disable with the toggle
    parentCheck = function() return MyDB.alertsEnabled end,
})
```

Next: see [Controls](settings-controls) for the full surface area and [Examples](settings-examples) for a fuller setup.
