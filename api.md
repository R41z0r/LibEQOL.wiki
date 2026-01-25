# Edit Mode API reference

## Core
- `AddFrame(frame, callback, defaultPosition)` – registers a frame for Edit Mode. `callback(frame, layoutName, point, x, y)` runs on move/reset; anchors stay relative to the frame’s current parent (or its existing relative frame when nudging). `defaultPosition` defaults to `{ point = "CENTER", x = 0, y = 0 }` relative to the parent. Opt-in overlay/label toggle via `defaultPosition.enableOverlayToggle = true` (alias `overlayToggleEnabled = true`). Control drag via `defaultPosition.allowDrag`/`dragEnabled` (boolean or `function(layoutName, layoutIndex)`). Control built-ins via `defaultPosition.showReset = false` (hide Reset Position) and `defaultPosition.showSettingsReset = false` (hide Settings Reset). Settings layout overrides: `defaultPosition.settingsSpacing`, `defaultPosition.settingsMaxHeight` (alias `defaultPosition.maxSettingsHeight`), `defaultPosition.sliderHeight`, `defaultPosition.dropdownHeight`, `defaultPosition.multiDropdownHeight`, `defaultPosition.multiDropdownSummaryHeight`, `defaultPosition.checkboxHeight`, `defaultPosition.colorHeight`, `defaultPosition.checkboxColorHeight`, `defaultPosition.dropdownColorHeight`, `defaultPosition.dividerHeight`, `defaultPosition.collapsibleHeight`.
- `GetFrameDefaultPosition(frame)` – returns the default position for a registered frame.
- `SetFrameResetVisible(frame, showReset)` – hide or re-show the automatic "Reset Position" button.
- `SetFrameSettingsResetVisible(frame, showReset)` – hide or re-show the Settings-side "Reset to Default" button for that frame.
- `SetFrameSettingsMaxHeight(frame, height)` – set a max height (in pixels) for the settings list only (the button bar is excluded); `nil` clears the override.
- `SetFrameOverlayToggleEnabled(frame, enabled)` – allow or hide the eye-button that toggles the selection label/overlay; default is disabled until you opt-in.
- `SetFrameDragEnabled(frame, enabledOrPredicate)` – allow/deny drag + keyboard nudging; accepts boolean or `function(layoutName, layoutIndex)`; `nil` clears the override.
- `SetFrameCollapseExclusive(frame, enabled)` – when enabled, expanding one collapsible header on that frame will collapse the others. `defaultPosition.collapseExclusive` / `exclusiveCollapse` does the same at registration time.
- Reset behavior: the Reset button sets each setting to its `default` (and `colorDefault` for color-enabled rows) if provided; settings without a `default` are skipped.

## Settings dialog
- `AddFrameSettings(frame, settingsTable)` – adds setting rows. See widget pages for schemas.
- `AddFrameSettingsButton(frame, data)` – adds a custom button under the settings list. `data` needs `text` and `click` handler.
- `internal:RefreshSettings()` – re-evaluates `isEnabled`/`disabled` predicates on visible rows.
- `internal:RefreshSettingValues(targetSettings?)` – re-runs `Setup` on visible rows so their displayed values match changes you applied in another setting’s `set(...)`. Optionally pass a table of setting row tables to refresh only those rows; by default all visible rows refresh.
- Settings rows support `tooltip = "..."` to show a GameTooltip on hover.

## Callbacks
- `RegisterCallback(event, callback)` – `event` is `"enter"`, `"exit"`, `"layout"`, `"layoutadded"`, `"layoutdeleted"`, `"layoutrenamed"`, `"layoutduplicate"`, or `"spec"`.
  - `layout` callback receives `(layoutName, layoutIndex)`.
  - `layoutadded` receives `(addedLayoutIndex, activateNewLayout, isLayoutImported, layoutType, layoutName)`; `activateNewLayout=true` means the new layout was activated immediately; `isLayoutImported=true` distinguishes imports from copy/new; `layoutType` is `Enum.EditModeLayoutType`.
  - `layoutdeleted` receives `(deletedLayoutIndex, deletedLayoutName)`; the name is pulled from the cached snapshot before refreshing layouts from the API.
  - `layoutrenamed` receives `(oldName, newName, layoutIndex)` where `layoutIndex` is the UI index (custom layouts are offset by +2).
  - `layoutduplicate` receives `(addedLayoutIndex, duplicateIndices, isLayoutImported, layoutType, layoutName)` when the added layout matches existing ones (uses `C_EditMode.ConvertLayoutInfoToString`; indices are UI indices, i.e. offset by +2 relative to `GetLayouts().layouts`; the name is the new layout’s name once, not per duplicate).
  - `spec` receives `(specIndex)` from `GetSpecialization()` (or nil if unavailable).
- `GetActiveLayoutName()` – returns the active Edit Mode layout.
- `GetActiveLayoutIndex()` – returns the active layout index.
- `IsInEditMode()` – returns `true` when Edit Mode is open.
- `GetLayouts()` – returns an array of `{ index, name, layoutType, isActive }` for UI indices (1/2 use `LAYOUT_STYLE_MODERN` / `LAYOUT_STYLE_CLASSIC` and `Enum.EditModeLayoutType.Modern` / `Enum.EditModeLayoutType.Classic` when available). `isActive` is `1` for the active layout, else `0`.

## SettingType values
Available via `EditMode.SettingType`:
- `Checkbox`
- `Dropdown`
- `MultiDropdown`
- `Slider`
- `Color`
- `CheckboxColor`
- `DropdownColor`
- `Divider`
- `Collapsible`
