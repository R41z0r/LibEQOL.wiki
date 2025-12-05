# Button / Text / Header (Settings)

Utility rows for the Blizzard Settings UI.

## Button
Custom action row using the Settings button template.
```lua
SettingsLib:CreateButton(cat, {
    text = "Open advanced options",
    click = function() Settings.OpenToCategory("MyAddonAdvanced") end,
    desc = "Jump to advanced options.",
    searchtags = { "advanced" },
    parent = someInitializer, -- optional gating
})
```

## Text (hint)
Small hint line.
```lua
SettingsLib:CreateText(cat, "Changes require reload.")
-- Table form for gating/search:
SettingsLib:CreateText(cat, { name = "Only with advanced", parentSection = advancedSection, searchtags = { "hint" } })
```

## Header
Section header.
```lua
SettingsLib:CreateHeader(cat, "Layout")
-- Table form mirrors CreateText:
SettingsLib:CreateHeader(cat, { name = "Advanced", parentSection = advancedSection })
```
