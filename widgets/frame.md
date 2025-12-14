# Frame

How to register a movable frame with Edit Mode and control the built-in UI affordances.

## Register
```lua
local EditMode = LibStub("LibEQOLEditMode-1.0")

-- Optional: label in the Edit Mode list / overlap menu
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
})
```

### Callback signature
`callback(frame, layoutName, point, x, y)` fires when the user moves or resets the frame; `point`/`x`/`y` are relative to the frame’s current parent (or its existing relative frame when nudging).

## `defaultPosition` options
- `point` / `x` / `y` – default anchor; defaults to `CENTER, 0, 0`.
- `allowDrag` / `dragEnabled` – `true`/`false` or `function(layoutName, layoutIndex)` to gate dragging + keyboard nudging.
- `enableOverlayToggle` / `overlayToggleEnabled` – show the eye-button that hides the selection label/overlay (default `false`).
- `showReset` – hide/show the built-in "Reset Position" button (default `true`).
- `showSettingsReset` – hide/show the Settings-side "Reset to Default" button (default `true`).
- `collapseExclusive` / `exclusiveCollapse` – make collapsible headers under this frame’s settings exclusive (expanding one collapses the others).

## Runtime toggles
- Drag: `EditMode:SetFrameDragEnabled(frame, value)`
- Overlay eye: `EditMode:SetFrameOverlayToggleEnabled(frame, enabled)`
- Reset buttons: `EditMode:SetFrameResetVisible(frame, show)` / `EditMode:SetFrameSettingsResetVisible(frame, show)`
- Exclusive collapsibles: `EditMode:SetFrameCollapseExclusive(frame, enabled)`

## Behavior notes
- Arrow keys nudge the selected frame (Shift = bigger steps) while Edit Mode is open.
- "Reset Position" uses the `defaultPosition` you passed; it also replays your callback with the default anchor/offset.
- Settings rows can be attached after registration via `AddFrameSettings(frame, {...})`; the Settings reset button respects `showSettingsReset`.
