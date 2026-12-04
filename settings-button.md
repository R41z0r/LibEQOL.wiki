# Button / Text / Header (Settings)

Utility rows for the Blizzard Settings UI.

## Button
Custom action row using the Settings button template.
```lua
SettingsLib:CreateButton(cat, {
    text = "Open advanced options",
    label = "Hint text", -- optional label to the left of the button
    click = function() Settings.OpenToCategory(advancedCategory:GetID()) end,
    desc = "Jump to advanced options.",
    searchtags = { "advanced" },
    parent = someInitializer, -- optional gating
    parentCheck = function() return MyDB.enabled end, -- optional bool/function
    isEnabled = function() return not InCombatLockdown() end,
    parentSection = advancedSection, -- optional: inherit visibility from an expandable section
})
```

## Text (hint)
Small hint line.
```lua
SettingsLib:CreateText(cat, "Changes require reload.")
-- Table form for gating/search:
SettingsLib:CreateText(cat, { name = "Only with advanced", parentSection = advancedSection, searchtags = { "hint" }, parent = someInitializer, parentCheck = function() return true end, isEnabled = function() return true end })
```

## Header
Section header.
```lua
SettingsLib:CreateHeader(cat, "Layout")
-- Table form mirrors CreateText:
SettingsLib:CreateHeader(cat, { name = "Advanced", parentSection = advancedSection, parent = someInitializer, parentCheck = function() return true end, isEnabled = function() return true end })
```
