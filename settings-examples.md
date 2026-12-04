# Settings Mode examples

## Compact setup
```lua
local SettingsLib = LibStub("LibEQOLSettingsMode-1.0")
local PREFIX = "MyAddon_" -- required: prefix or variable per control (SetVariablePrefix is deprecated)
-- Deprecated: SetVariablePrefix("MyAddon_") still works for now, but will be removed.
-- Prefer passing prefix per control.
-- Optional: badge resolver (deprecated). Prefer SetNewTagResolverForPrefix("MyAddon_", fn).
-- SettingsLib:SetNewTagResolver(function(idOrVar)
--     return idOrVar == "MyAddon_NewFeature"
-- end)

local cat = SettingsLib:CreateRootCategory("My AddOn")

-- Checkbox
SettingsLib:CreateCheckbox(cat, {
    key = "Enabled",
    name = "Enable features",
    default = true,
    get = function() return MyDB.enabled end,
    set = function(value) MyDB.enabled = value end,
    prefix = PREFIX,
})

-- Slider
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
    prefix = PREFIX,
})

-- Multi dropdown
SettingsLib:CreateMultiDropdown(cat, {
    key = "Roles",
    name = "Roles",
    values = { { text = "Tank", value = "TANK" }, { text = "Healer", value = "HEALER" }, { text = "DPS", value = "DPS" }, },
    getSelection = function() return MyDB.roles end,
    setSelection = function(selection) MyDB.roles = selection end,
    prefix = PREFIX,
})

-- Sound dropdown
SettingsLib:CreateSoundDropdown(cat, {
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

-- Input (export string)
SettingsLib:CreateInput(cat, {
    key = "ExportString",
    name = "Export string",
    get = function() return MyDB.exportString end,
    set = function(value) MyDB.exportString = value end,
    readOnly = true,
    selectAllOnFocus = true,
    multiline = true,
    multilineHeight = 80,
    prefix = PREFIX,
})

-- Extra button
SettingsLib:CreateButton(cat, {
    text = "Open advanced options",
    click = function() Settings.OpenToCategory(advancedCategory:GetID()) end,
})
```

## Dynamic options
```lua
SettingsLib:CreateDropdown(cat, {
    key = "Profile",
    name = "Profile",
    default = "Default",
    optionfunc = function()
        local list = {}
        for _, profile in ipairs(MyDB.profiles) do
            list[profile.key] = profile.name
        end
        return list
    end,
    get = function() return MyDB.activeProfile end,
    set = function(value) MyDB.activeProfile = value end,
    prefix = PREFIX,
})

-- Scrollable dropdown for long lists
SettingsLib:CreateScrollDropdown(cat, {
    key = "ProfileScroll",
    name = "Profile (scroll)",
    default = "Default",
    optionfunc = function() return MyDB.profiles end,
    height = 220,
    get = function() return MyDB.activeProfile end,
    set = function(value) MyDB.activeProfile = value end,
    prefix = PREFIX,
})
```

## Keybind row
```lua
SettingsLib:CreateKeybind(cat, {
    bindingIndex = GetBindingIndex("MYADDON_ACTION"), -- or a direct index
    searchtags = { "key", "hotkey" },
})
```

## Notify downstream listeners
Trigger `Settings.NotifyUpdate` when a control changes. Set `notify = true` to reuse the setting’s variable, or pass a custom tag.
```lua
local checkbox, setting = SettingsLib:CreateCheckbox(cat, {
    prefix = "MyAddon_",
    key = "UseAdvanced",
    name = "Use advanced mode",
    default = false,
    get = function() return MyDB.useAdvanced end,
    set = function(val) MyDB.useAdvanced = val end,
    notify = "MyAddon_UseAdvancedChanged",
})
-- Or later:
SettingsLib:AttachNotify(setting, "MyAddon_UseAdvancedChanged")
```

## “New” badges
```lua
SettingsLib:SetNewTagResolver(function(idOrVar)
    return MyAddonNewFlags[idOrVar] == true
end)
```
Pass the setting variable (or category ID) into your flag table to light up the badge.

See also the raw example files shipped with the repo:
- `examples/EditModeExamples.lua` in the main repo (Edit Mode widgets).
- `docs/overlay-toggle-example.lua` in this wiki for Edit Mode toggles.
