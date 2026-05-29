# Standalone settings dialog

`LibEQOLEditMode-1.0` can now reuse its settings dialog outside Blizzard Edit Mode. This is strictly opt-in through the standalone API; the normal Edit Mode flow stays unchanged by default, so existing addons remain backward-compatible.

The API reuses the shared dialog instance that Edit Mode uses internally, but only switches it into a standalone context when you call the new standalone entry point.

## Reuse a registered frame

If the frame was already registered with `AddFrame`, you can open the same settings sheet outside Edit Mode and optionally override title/position:

```lua
local EditMode = LibStub("LibEQOLEditMode-1.0")

local dialog, err = EditMode:ShowStandaloneSettingsDialog(MyFrame, {
    title = "My Overlay",
    point = "CENTER",
    relativeTo = UIParent,
    relativePoint = "CENTER",
    x = 0,
    y = 0,
    onHide = function(_, frame)
        print("Closed standalone settings for", frame:GetName())
    end,
})

if not dialog then
    print("Could not open standalone settings:", err)
end
```

When `settings`, `buttons`, or `defaultPosition` are omitted, the dialog falls back to data already registered for that frame through:
- `AddFrameSettings(frame, settingsTable)`
- `AddFrameSettingsButton(frame, data)`
- `AddFrame(frame, callback, defaultPosition)`

## Use it without `AddFrame`

You can also spawn a settings panel for any frame even when it is not registered with Edit Mode, as long as you supply rows and optionally a reset position:

```lua
local EditMode = LibStub("LibEQOLEditMode-1.0")

local function openPreviewSettings()
    local dialog, err = EditMode:ShowStandaloneSettingsDialog(MyPreviewFrame, {
        title = "Preview settings",
        settings = {
            {
                name = "Show title",
                kind = EditMode.SettingType.Checkbox,
                default = true,
                get = function() return MyDB.showTitle end,
                set = function(_, value) MyDB.showTitle = value end,
            },
            {
                name = "Scale",
                kind = EditMode.SettingType.Slider,
                minValue = 0.5,
                maxValue = 2,
                valueStep = 0.05,
                default = 1,
                get = function() return MyDB.scale end,
                set = function(_, value) MyDB.scale = value end,
                formatter = function(value) return string.format("%.2fx", value) end,
            },
        },
        buttons = {
            {
                text = CLOSE,
                click = function()
                    EditMode:HideStandaloneSettingsDialog(MyPreviewFrame)
                end,
            },
        },
        defaultPosition = { point = "CENTER", x = 0, y = 0 },
        showReset = true,
        showSettingsReset = true,
        settingsMaxHeight = 260,
    })

    if not dialog then
        print("Could not open preview settings:", err)
    end
end
```

The setting row schema is the same as `AddFrameSettings`. `get`, `set`, `isEnabled`, `disabled`, `getCollapsed`, and similar callbacks still receive the usual `(layoutName, layoutIndex)` arguments when the row type supports them.

## API

### `ShowStandaloneSettingsDialog(frame, options?)`

Opens the shared settings dialog in standalone mode and returns `dialog`, or `nil, err` on failure.

Supported `options`:
- `title` – dialog title override. Defaults to `frame.editModeName`, `frame:GetName()`, or the registered title source.
- `settings` – settings rows to render. Omit this to reuse rows registered with `AddFrameSettings`.
- `buttons` – bottom action buttons. Omit this to reuse buttons registered with `AddFrameSettingsButton`.
- `defaultPosition` – frame position used by the built-in "Reset Position" button.
- `showReset` – force show/hide the "Reset Position" button.
- `showSettingsReset` – force show/hide the "Reset to Default" button above the divider.
- `settingsSpacing` – vertical gap between settings rows for this dialog instance.
- `settingsMaxHeight` / `maxSettingsHeight` – cap the settings list height before it scrolls.
- `point`, `relativePoint`, `relativeTo`, `x`, `y` – anchor override for the dialog itself.
- `anchorPoint`, `anchorRelativePoint`, `anchorTo`, `offsetX`, `offsetY` – aliases for the anchor fields above.
- `onHide` – callback invoked as `onHide(dialog, frame)` when the standalone dialog closes.

Failure cases:
- Returns `nil, "standalone settings are unavailable while edit mode is active"` when Blizzard Edit Mode is currently open.
- Returns `nil, "no settings, buttons, or reset position were provided for this frame"` when the call does not resolve to any visible content.

### `HideStandaloneSettingsDialog(frame?)`

Hides the active standalone dialog and returns `true` when one was closed. If `frame` is passed, the dialog is only hidden when it currently belongs to that frame.

### `HideSettingsDialog(frame?)`

Hides the active shared settings dialog in any mode and returns `true` when one was closed. If `frame` is passed, the dialog is only hidden when it currently belongs to that frame. Use this before unregistering or deleting a frame whose settings may be open.

### `IsStandaloneSettingsDialogShown(frame?)`

Returns `true` when the shared dialog is currently open in standalone mode. If `frame` is passed, it only returns `true` when that frame owns the active standalone dialog.

## Behavior notes

- Only one dialog exists. Opening a standalone dialog updates the shared instance; it does not create a second window.
- The overlay eye-button is Edit-Mode-only and stays hidden in standalone mode.
- If you do not pass an anchor override, the dialog reuses its last dragged position.
- The built-in "Reset Position" button resets the target frame directly. If the frame was registered with `AddFrame`, the normal move callback is fired as well. For unregistered frames, only the anchor reset happens.
- `settingsMaxHeight` only limits the scroll area with the settings rows. The button bar below it is not part of the cap.
