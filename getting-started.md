# Getting started (Edit Mode)

Looking for the Blizzard Settings UI helper? See [Settings Mode → Getting started](settings-getting-started).

A minimal path to embed and use the `LibEQOLEditMode` sublib from `LibEQOL`.

## Install / embed

LibEQOLEditMode uses Blizzard Edit Mode on WoW Retail and WoW Forever.

### Standalone or public embed

Install the standalone `LibEQOL` addon under `Interface/AddOns`, or place a copy under your addon's `libs/` folder. For a public embed, load LibStub before `libs/LibEQOL/LibEQOL.xml` in your TOC. If you load files from XML, include the library with this line after LibStub.

```xml
<Include file="libs/LibEQOL/LibEQOL.xml" />
```

In a Lua file loaded after LibEQOL, use the public lookup. `LibEQOL-1.0` is a compatibility alias for `LibEQOLEditMode-1.0`. Both names resolve to the highest public version loaded.

```lua
local EditMode = LibStub("LibEQOLEditMode-1.0")
```

### Private Edit Mode embed

Place your copy under `libs/LibEQOL/`. Load `LibEQOLEditModePrivate.xml` from your TOC before the Lua files that use it.

```text
libs/LibEQOL/LibEQOLEditModePrivate.xml
MyAddon.lua
```

If you load files from XML, use this include before your addon scripts.

```xml
<Include file="libs/LibEQOL/LibEQOLEditModePrivate.xml" />
```

In `MyAddon.lua`, get the library from the private addon table passed to your Lua file.

```lua
local _, addon = ...
local EditMode = addon.LibEQOLEditMode
```

This entry point loads only the Edit Mode helper and works without LibStub. It can coexist with public copies and with private copies from other addons. Each private instance runs the version shipped by its own addon. Its Edit Mode manager eye controls the frames registered with that instance.

## First frame

Use the `EditMode` local from the entry point you chose in the same Lua file.

```lua
-- Make a frame movable via Edit Mode
EditMode:AddFrame(MyFrame, function(frame, layoutName, point, x, y)
    frame:ClearAllPoints()
    frame:SetPoint(point, UIParent, point, x, y)
end, { point = "CENTER", x = 0, y = 0 })
```

## Add settings rows
```lua
EditMode:AddFrameSettings(MyFrame, {
    {
        name = "Show title",
        kind = EditMode.SettingType.Checkbox,
        default = true,
        get = function(layout) return MyDB[layout].showTitle end,
        set = function(layout, value) MyDB[layout].showTitle = value end,
    },
    {
        name = "Size",
        kind = EditMode.SettingType.Slider,
        minValue = 0.5,
        maxValue = 2,
        valueStep = 0.05,
        default = 1,
        get = function(layout) return MyDB[layout].scale end,
        set = function(layout, value) MyDB[layout].scale = value end,
        formatter = function(value) return string.format("%.2fx", value) end,
    },
})
```

## Buttons and callbacks
```lua
EditMode:AddFrameSettingsButton(MyFrame, {
    text = "Open full config",
    click = function() OpenOptionsFrameToCategory("MyAddon") end,
})

EditMode:RegisterCallback("layout", function(layoutName)
    print("Now editing layout:", layoutName)
end)
```

## Tips
- Edit Mode is blocked in combat; movement callbacks will not fire there.
- Call `EditMode.internal:RefreshSettings()` after changing data that drives `isEnabled`/`disabled` logic for visible rows.
- Call `EditMode.internal:RefreshSettingValues()` if you change other setting values inside a `set(...)` handler and want the visible rows to update immediately.
- `AddFrame` callback signature: `callback(frame, layoutName, point, x, y)`; anchors stay relative to the frame’s parent (or its existing relative frame when nudging).
- Per-frame flags (set on the `defaultPosition` table passed to `AddFrame`, or via the setter APIs later):
  - Overlay toggle: `enableOverlayToggle = true` (alias `overlayToggleEnabled = true`) or `EditMode:SetFrameOverlayToggleEnabled(frame, true)`.
  - Drag/nudge: `allowDrag`/`dragEnabled` = boolean or `function(layoutName, layoutIndex)`, or `EditMode:SetFrameDragEnabled(frame, value)`.
  - Exclusive collapsibles: `collapseExclusive = true` (alias `exclusiveCollapse = true`), or `EditMode:SetFrameCollapseExclusive(frame, true)`.
- See `examples/EditModeExamples.lua` (https://raw.githubusercontent.com/R41z0r/LibEQOL/main/examples/EditModeExamples.lua) or `docs/overlay-toggle-example.lua` for working examples (overlay toggle, drag predicate, collapse-exclusive). GIF: https://raw.githubusercontent.com/wiki/R41z0r/LibEQOLWiki/assets/widgets/frames/example-hideoverlay.gif
- Arrow keys nudge the selected frame (Shift for larger steps) while Edit Mode is active.
