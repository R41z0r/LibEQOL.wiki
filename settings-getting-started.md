# Getting started (Settings Mode)

Minimal flow to add a Settings category with a few rows.

Settings Mode uses Blizzard Settings on WoW Retail and WoW Forever. Load the packaged standalone addon or embed `LibEQOL.xml` after LibStub.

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
-- SettingsLib:AttachNotify(setting, "MyTag")
```

## 2) Create a category
```lua
local rootCategory = SettingsLib:CreateRootCategory("My AddOn")
-- or SettingsLib:CreateCategory(parentCategory, "Subsection")
```

### Optional Canvas layout

Available in LibEQOL `26` and later (Settings Mode `25.1.0` or later). Categories use Vertical Layout by default. To opt in to Canvas, pass `{ canvas = true }` when creating the category.

```lua
local rootCategory = SettingsLib:CreateRootCategory("My AddOn", nil, nil, nil, { canvas = true })
local general = SettingsLib:CreateCategory(rootCategory, "General")

-- Override the inherited layout for this category and its descendants.
local searchable = SettingsLib:CreateCategory(rootCategory, "Advanced", nil, nil, nil, { canvas = false })
```

The existing control calls, settings keys, and saved values stay the same. Canvas displays the same rows using Blizzard's settings-list template. For an in-game toggle, save the choice and apply it when creating the categories after `/reload`.

**Workaround for the Discord search error.** Blizzard's global Options search skips Canvas categories, so their controls no longer appear in its results. In an in-game A/B test with Sensei on WoW Forever 1.60.1 (build 71139), searching for `Discord` reproduced `ADDON_ACTION_FORBIDDEN` for `IsUserOAuthed()` with Vertical Layout and did not reproduce it with Canvas. Other addons that still register Vertical Layout categories can continue to trigger the Blizzard bug. [WoWUIBugs #873](https://github.com/Stanzilla/WoWUIBugs/issues/873)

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
    values = { "ReadyCheck", "RaidWarning" },
    previewSoundFunc = function(value)
        PlaySound(value == "RaidWarning" and SOUNDKIT.RAID_WARNING or SOUNDKIT.READY_CHECK, "Master")
    end,
    get = function() return MyDB.sound end,
    set = function(value) MyDB.sound = value end,
    playbackChannel = "Master",
    prefix = PREFIX,
})
```

## 4) Optional helpers
- Gate a row behind another initializer: pass `parent = otherInitializer` and optionally `parentCheck = function() return condition end`.
- Disable modification without a parent: pass `isEnabled = function() return condition end` (uses `AddModifyPredicate`).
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
    previewSoundFunc = function(value)
        PlaySound(value == "RaidWarning" and SOUNDKIT.RAID_WARNING or SOUNDKIT.READY_CHECK, "Master")
    end,
    get = function() return MyDB.sound end,
    set = function(v) MyDB.sound = v end,
    prefix = PREFIX,
    parent = alerts,                               -- hide/disable with the toggle
    parentCheck = function() return MyDB.alertsEnabled end,
})
```

For a persisted ordered list, see [Sortable List](settings-sortable-list).

Next: see [Controls](settings-controls) for the full surface area and [Examples](settings-examples) for a fuller setup.
