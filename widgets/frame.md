# Frame

Set `editModeName` before registering the frame. The overlay and overlap chooser use that name. For snapping, selecting frames from another addon and adding a searchable visibility row, see [Cross-addon Edit Mode](cross-addon-edit-mode).

## Register
```lua
local EditMode = LibStub("LibEQOLEditMode-1.0")

-- Optional label for the overlay and overlap chooser
MyFrame.editModeName = "My Overlay"

EditMode:AddFrame(MyFrame, function(frame, layoutName, point, x, y)
    frame:ClearAllPoints()
    frame:SetPoint(point, UIParent, point, x, y)
end, {
    point = "CENTER", x = 0, y = 0,          -- default position
    allowDrag = true,                        -- disable or gate dragging
    enableOverlayToggle = true,              -- show the eye-button to hide the label/overlay
    showReset = false,                       -- hide "Reset Position" button
    showSettingsReset = false,               -- hide Settings reset button for this frame
    settingsSpacing = 1,                     -- vertical gap between settings rows
    settingsMaxHeight = 240,                 -- cap settings list height (scrolls if needed; buttons below are not included)
    sliderHeight = 28,                       -- slider row height
    inputHeight = 28,                        -- input row height
    dropdownHeight = 28,                     -- dropdown row height
    dividerHeight = 12,                      -- divider row height
})
```

### Callback signature
`callback(frame, layoutName, point, x, y)` fires when the user moves or resets the frame; `point`/`x`/`y` are relative to the frame’s current parent (or its existing relative frame when nudging).

## `defaultPosition` options
- `point` / `x` / `y` – default anchor; defaults to `CENTER, 0, 0`.
- `allowDrag` / `dragEnabled` – `true` or `function(layoutName, layoutIndex)` to gate dragging and keyboard nudging. Use `dragEnabled = false` to disable both.
- `enableOverlayToggle` / `overlayToggleEnabled` – show the eye-button that hides the selection label/overlay (default `false`).
- `showReset` – hide/show the built-in "Reset Position" button (default `true`).
- `showSettingsReset` – hide/show the Settings-side "Reset to Default" button (default `true`).
- `collapseExclusive` / `exclusiveCollapse` – make collapsible headers under this frame’s settings exclusive (expanding one collapses the others).
- `settingsSpacing` – vertical gap between settings rows (default `2`).
- `settingsMaxHeight` / `maxSettingsHeight` – cap the settings list height (scrolls when content exceeds this; default unlimited). The cap applies to the list only and ignores the button bar below.
- `sliderHeight` – row height for slider settings (default `32`).
- `inputHeight` – row height for input settings (default `32`).
- `dropdownHeight` – row height for dropdown rows (default `32`).
- `multiDropdownHeight` – row height for multi dropdown rows without summary (default `32`).
- `multiDropdownSummaryHeight` – row height for multi dropdown rows with summary (default `48`).
- `checkboxHeight` – row height for checkbox rows (default `32`).
- `colorHeight` – row height for color rows (default `32`).
- `checkboxColorHeight` – row height for checkbox + color rows (default `32`).
- `dropdownColorHeight` – row height for dropdown + color rows (default `32`).
- `dividerHeight` – row height for divider rows (default `16`).
- `collapsibleHeight` – row height for collapsible headers (default `24`).

## Optional overlay color

Available in LibEQOL `26` and later.

Pass `overlayColor = { 0.25, 0.65, 0.95 }` in `defaultPosition` to tint the Edit Mode overlay for that frame. Use RGB components from 0 to 1. The selected frame uses a white outline for contrast. The overlay toggle also hides the custom overlay.

## Runtime toggles
- Drag: `EditMode:SetFrameDragEnabled(frame, value)`
- Overlay eye: `EditMode:SetFrameOverlayToggleEnabled(frame, enabled)`
- Reset buttons: `EditMode:SetFrameResetVisible(frame, show)` / `EditMode:SetFrameSettingsResetVisible(frame, show)`
- Settings list max height: `EditMode:SetFrameSettingsMaxHeight(frame, height)`
- Exclusive collapsibles: `EditMode:SetFrameCollapseExclusive(frame, enabled)`

## Behavior notes
- Arrow keys nudge the selected frame (Shift = bigger steps) while Edit Mode is open.
- "Reset Position" uses the `defaultPosition` you passed; it also replays your callback with the default anchor/offset.
- Settings rows can be attached after registration via `AddFrameSettings(frame, {...})`; the Settings reset button respects `showSettingsReset`.
