# Getting started (Edit Mode)

Looking for the Blizzard Settings UI helper? See [Settings Mode → Getting started](settings-getting-started).

A minimal path to embed and use the `LibEQOLEditMode` sublib from `LibEQOL`.

## Install / embed
- Standalone: drop `LibEQOL` into `Interface/AddOns` and enable it (loads automatically).
- Embedded: place it under `libs/` and include the XML before you call the API.
  ```
  <Include file="libs/LibEQOL/LibEQOL.xml" />
  ```
  Packaged zips (BigWigs packager) automatically suffix internal template names with `@project-abbreviated-hash@` to avoid “Deferred XML Node … already exists” errors when multiple addons embed the lib.

## First frame
```lua
local EditMode = LibStub("LibEQOLEditMode-1.0")

-- Make a frame movable via Edit Mode
EditMode:AddFrame(MyFrame, function(frame, layoutName, point, x, y)
    frame:ClearAllPoints()
    frame:SetPoint(point, UIParent, point, x, y)
end, { point = "CENTER", x = 0, y = 0 })
```
Set `MyFrame.editModeName = "My Overlay"` to change the label in the Edit Mode list / overlap menu. The `defaultPosition` table also accepts flags to gate drag, show the overlay eye-button, and hide reset buttons—see the quick reference below or the [Frame widget](frame) page for the full list.

Common flags on `defaultPosition` (all optional):
- `allowDrag`/`dragEnabled` = `true`/`false` or `function(layoutName, layoutIndex)` to gate dragging + keyboard nudging.
- `enableOverlayToggle`/`overlayToggleEnabled` = `true` to show the eye-button that hides the selection label/overlay.
- `showReset = false` to hide the "Reset Position" button; `showSettingsReset = false` to hide the Settings reset button for that frame.
- `collapseExclusive`/`exclusiveCollapse` = `true` to make collapsible headers under this frame’s settings exclusive.
- `settingsMaxHeight`/`maxSettingsHeight` = number to cap the settings list height (scrolls when needed; the button bar below is not included).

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

## Open the same panel outside Edit Mode
```lua
local dialog, err = EditMode:ShowStandaloneSettingsDialog(MyFrame, {
    title = "My Overlay",
    point = "CENTER",
    relativeTo = UIParent,
    relativePoint = "CENTER",
    x = 0,
    y = 0,
})

if not dialog then
    print("Could not open settings:", err)
end
```

This is opt-in and does not change the normal Edit Mode behavior unless you call it. It reuses the same dialog widget and, by default, the same rows/buttons you registered with `AddFrameSettings` and `AddFrameSettingsButton`. You can also pass `settings`, `buttons`, and `defaultPosition` directly to build a standalone popup for an unregistered frame. See [Standalone settings dialog](standalone-settings-dialog) for the full option list.

## Tips
- Entry point: `LibStub("LibEQOLEditMode-1.0")`; `LibEQOL-1.0` stays as a compatibility alias.
- Load `LibStub` before the library when embedding.
- Edit Mode is blocked in combat; movement callbacks will not fire there.
- `ShowStandaloneSettingsDialog` returns `nil, err` while Edit Mode is active; only one shared dialog exists at a time.
- Call `EditMode.internal:RefreshSettings()` after changing data that drives `isEnabled`/`disabled` logic for visible rows.
- Call `EditMode.internal:RefreshSettingValues()` if you change other setting values inside a `set(...)` handler and want the visible rows to update immediately (pass an optional table of specific setting rows to refresh only those).
- `AddFrame` callback signature: `callback(frame, layoutName, point, x, y)`; anchors stay relative to the frame’s parent (or its existing relative frame when nudging).
- Per-frame flags (set on the `defaultPosition` table passed to `AddFrame`, or via the setter APIs later):
  - Overlay toggle: `enableOverlayToggle = true` (alias `overlayToggleEnabled = true`) or `EditMode:SetFrameOverlayToggleEnabled(frame, true)`.
  - Drag/nudge: `allowDrag`/`dragEnabled` = boolean or `function(layoutName, layoutIndex)`, or `EditMode:SetFrameDragEnabled(frame, value)`.
  - Reset buttons: `showReset = false` hides the "Reset Position" button; `showSettingsReset = false` hides the Settings reset button for that frame. Runtime: `SetFrameResetVisible` / `SetFrameSettingsResetVisible`.
  - Settings list height: `settingsMaxHeight`/`maxSettingsHeight` or runtime `SetFrameSettingsMaxHeight` (caps the list only; button bar is excluded).
  - Exclusive collapsibles: `collapseExclusive = true` (alias `exclusiveCollapse = true`), or `EditMode:SetFrameCollapseExclusive(frame, true)`.
  - Settings layout: `settingsSpacing`, `settingsMaxHeight`, `sliderHeight`, `dropdownHeight`, `multiDropdownHeight`, `multiDropdownSummaryHeight`, `checkboxHeight`, `colorHeight`, `checkboxColorHeight`, `dropdownColorHeight`, `inputHeight`, `dividerHeight`, `collapsibleHeight`.
- Need more detail? See the [Frame widget](frame) page for the full surface area.
- Need the dialog outside Edit Mode? See [Standalone settings dialog](standalone-settings-dialog).
- See `examples/EditModeExamples.lua` (https://raw.githubusercontent.com/R41z0r/LibEQOL/main/examples/EditModeExamples.lua) or `docs/overlay-toggle-example.lua` for working examples (overlay toggle, drag predicate, collapse-exclusive). GIF: https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/widgets/frames/example-hideoverlay.gif
- Arrow keys nudge the selected frame (Shift for larger steps) while Edit Mode is active.
