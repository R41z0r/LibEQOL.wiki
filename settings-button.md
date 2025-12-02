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
```

## Header
Section header.
```lua
SettingsLib:CreateHeader(cat, "Layout")
```
