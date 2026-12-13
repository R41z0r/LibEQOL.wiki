# Edit Mode API reference

See [Cross-addon Edit Mode](cross-addon-edit-mode) for public and private examples of the Blizzard Edit Mode integration.

## Native module loading
- Default behavior is unchanged: `LibEQOL.xml` loads `LibEQOLEditMode-1.0`.
- To use the optional native flow, additionally include `LibEQOLNativeEditMode.xml` and fetch `LibStub("LibEQOLNativeEditMode-1.0")`.

## Native control API
- `EnterEditMode()` – shows the native manager and enters edit mode.
- `ExitEditMode()` – hides the native manager and exits edit mode.
- `ToggleEditMode()` – toggles native edit mode.
- `SetSnapEnabled(enabled)` / `GetSnapEnabled()` – toggle/query native snap behavior.
- `SetGridEnabled(enabled)` / `GetGridEnabled()` – toggle/query native grid visibility.
- `SetGridSize(size)` / `GetGridSize()` – set/query native grid density.

## Core
- `SetFrameSettingsMaxHeight(frame, height)` – set a max height (in pixels) for the settings list only (the button bar is excluded); `nil` clears the override.
- `SetFrameSettingsResetVisible(frame, showReset)` – hide or re-show the Settings-side "Reset to Default" button for that frame.
- `AddFrame(frame, callback, defaultPosition)` – registers a frame for Edit Mode. `callback(frame, layoutName, point, x, y)` runs on move/reset; anchors stay relative to the frame’s current parent (or its existing relative frame when nudging). `defaultPosition` defaults to `{ point = "CENTER", x = 0, y = 0 }` relative to the parent. Opt-in overlay/label toggle via `defaultPosition.enableOverlayToggle = true` (alias `overlayToggleEnabled = true`). Use a drag predicate `function(layoutName, layoutIndex)`, or set `defaultPosition.dragEnabled = false` to disable dragging and nudging. Control built-ins via `defaultPosition.showReset = false` (hide Reset Position) and `defaultPosition.showSettingsReset = false` (hide Settings Reset). Settings layout overrides: `defaultPosition.settingsSpacing`, `defaultPosition.settingsMaxHeight` (alias `defaultPosition.maxSettingsHeight`), `defaultPosition.sliderHeight`, `defaultPosition.dropdownHeight`, `defaultPosition.multiDropdownHeight`, `defaultPosition.multiDropdownSummaryHeight`, `defaultPosition.checkboxHeight`, `defaultPosition.colorHeight`, `defaultPosition.checkboxColorHeight`, `defaultPosition.dropdownColorHeight`, `defaultPosition.inputHeight`, `defaultPosition.dividerHeight`, `defaultPosition.collapsibleHeight`.
- `GetFrameDefaultPosition(frame)` – returns the default position for a registered frame.
- `SetFrameResetVisible(frame, showReset)` – hide or re-show the automatic "Reset Position" button.
- `SetFrameOverlayToggleEnabled(frame, enabled)` – allow or hide the eye-button that toggles the selection label/overlay; default is disabled until you opt-in.
- `SetFrameDragEnabled(frame, enabledOrPredicate)` – allow/deny drag + keyboard nudging; accepts boolean or `function(layoutName, layoutIndex)`; `nil` clears the override.
- `SetFrameCollapseExclusive(frame, enabled)` – when enabled, expanding one collapsible header on that frame will collapse the others. `defaultPosition.collapseExclusive` / `exclusiveCollapse` does the same at registration time.
- Reset behavior: the Reset button sets each setting to its `default` (and `colorDefault` for CheckboxColor rows) if provided; settings without a `default` are skipped.

## Snapping
With Snap enabled, `AddFrame` provides eligible selections to the shared snap lookup. Dragging uses the current Blizzard snap settings and considers both Blizzard targets and visible selections from compatible addons. LibEQOL supplies `HasValidSelectionRect()` on registered selections and skips unavailable geometry. The normal move callback receives the dropped position. Save that position without storing a reference to the snap target.

## Drag cancellation

Set the optional `defaultPosition.onDragCancel = function(frame) ... end` when calling `AddFrame` if your addon needs to discard temporary drag state or restore its own positioning. A drag belongs to the selection overlay, registered frame callback, and Edit Mode context it started with. Starting another drag, entering combat, or invalidating the context (for example, on a layout or specialization change or when leaving Edit Mode) cancels the active drag. Releasing a drag that is no longer allowed also cancels it.

Cancellation skips the usual `callback(frame, layoutName, point, x, y)` for that drag. The library ignores a release when there is no active drag for that selection. The library calls `onDragCancel(frame)` only if the original selection overlay and registered callback still own the frame. A successful release requires valid frame geometry before the library can report a position.

The cancel hook runs immediately, including when combat starts. In combat, the library defers stopping movement on a protected frame and clearing the snap preview until `PLAYER_REGEN_ENABLED`. For addon cleanup, queue protected frame changes until after combat. If your cleanup depends on the new layout or specialization, wait for the corresponding callback or for your addon to finish switching contexts, then read the current layout and recheck that the frame still belongs to it before restoring its position.

## Anchor mode

`ConfigureAnchorMode(config)` installs one controller for the LibEQOL instance and adds a button to the Edit Mode manager. The addon owns the mode state. The mode is active while Edit Mode is open and `config.isActive()` returns `true`. Pass `nil` to remove the controller and hide the button. Replacing the configuration table or clearing it cancels any in-progress selection drag.

| Field | Behavior |
| --- | --- |
| `isActive()` | Reports whether the addon has enabled anchor mode. |
| `toggle()` | Called when the manager button is clicked outside combat. Update your addon’s mode state here. The button refreshes after the call. |
| `label`, `icon` | Button text and optional icon texture. If supplied, the icon takes the place of the text. The text falls back to `title`. |
| `title`, `tooltip` | Tooltip heading and optional description. The heading falls back to `label`. |
| `select(frame)` | Return `true` to handle selection yourself and skip the ordinary frame settings dialog. Other return values fall through to normal selection. |
| `canDrag(frame)` | For mouse dragging, return `true` to allow or `false` to deny. Omit the callback or return `nil` to use the frame’s regular drag permission. Arrow-key nudges require an explicit `true` from this callback and no active mouse drag. They can apply without an ordinary Edit Mode selection, so restrict them here to the frame your controller selected. |
| `dragStart(frame)`, `dragStop(frame)` | Optional hooks called before movement and after a successful mouse release. Each arrow-key nudge also uses these hooks around the position update. |
| `dragCancel(frame)` | Optional cancellation hook for an owned mouse drag. It receives the registered frame, which is the selection overlay’s parent. It takes the place of `defaultPosition.onDragCancel` for anchor-mode drags. |

Use `RefreshAnchorModeButton()` when external changes to the controller’s active state or button appearance need to be reflected immediately. The button is disabled in combat. `OpenFrameSettings(frame, groupId?)` returns `false` while anchor mode is active.

Anchor-mode drags skip the snap preview and magnetism. Mouse releases and arrow-key nudges skip the usual `AddFrame` position callback. Use `dragStop(frame)` to read and persist the anchor position the addon needs. A mouse release cancels if the drag is no longer allowed or if the active controller changed since it began.

The cancel hook runs immediately if the original selection and registered callback still own the frame, including when combat starts. Stopping movement on a protected frame is deferred until `PLAYER_REGEN_ENABLED`. Defer any protected frame changes in addon cleanup until after combat as well.

## Settings dialog
- `HideSettingsDialog(frame?)` closes the active dialog in either mode, optionally restricted to its owning frame.
- `IsStandaloneSettingsDialogShown(frame?)` – returns whether the shared dialog is currently shown in standalone mode; optional `frame` filters by owner.
- `HideStandaloneSettingsDialog(frame?)` – hides the active standalone dialog and returns `true` when it closed. If `frame` is provided, it only closes when that frame owns the active standalone dialog.
- `AddFrameSettings(frame, settingsTable)` – adds setting rows. See widget pages for schemas.
- `AddFrameSettingsButton(frame, data)` – adds a custom button under the settings list. `data` needs `text` and `click` handler.
- `internal:RefreshSettings()` – re-evaluates `isEnabled`/`disabled` predicates on visible rows.
- `internal:RefreshSettingValues(targetSettings?)` – re-runs `Setup` on visible rows so their displayed values match changes you applied in another setting’s `set(...)`. Optionally pass a table of setting row tables to refresh only those rows; by default all visible rows refresh.
- Settings rows support `tooltip = "..."` to show a GameTooltip on hover.

Settings refreshes and updates to the open dialog for the same frame and mode wait while a settings row owns an open dropdown, a color picker, keyboard focus, or a held mouse button. Menus and color pickers opened elsewhere do not delay these updates. Switching frames or dialog modes closes the current row interactions before displaying the new settings. A focused input can commit to the current row on a normal switch or close.

Context invalidation discards queued settings refreshes and dialog updates and closes the settings row interactions without committing pending input. When a row is released for reuse, its interactions are closed and stale callbacks cannot apply changes to the replacement setting.


### Load frame settings on first use

Call `SetFrameSettingsLoader(frame, loader)` after registering the frame with `AddFrame`. The library calls the loader without arguments the first time an Edit Mode or standalone settings dialog needs that frame’s registered rows. The loader calls `AddFrameSettings(frame, settingsTable)` to supply the rows.

```lua
local EditMode = LibStub("LibEQOLEditMode-1.0")

-- MyFrame is already registered with EditMode:AddFrame.
EditMode:SetFrameSettingsLoader(MyFrame, function()
    EditMode:AddFrameSettings(MyFrame, {
        {
            name = "Opacity",
            kind = EditMode.SettingType.Slider,
            minValue = 0.1,
            maxValue = 1,
            valueStep = 0.1,
            default = 1,
            get = function() return MyFrame:GetAlpha() end,
            set = function(_, value) MyFrame:SetAlpha(value) end,
        },
    })
end)
```

- Calling `AddFrameSettings` directly clears any pending loader. Rows already registered for the frame take precedence over a loader. Pass `nil` as the loader to clear it.
- A standalone dialog supplied with an `options.settings` table uses that table and leaves the frame’s loader pending.
- A successful call consumes the loader. If it raises an error, WoW’s error handler receives it. The next frame-settings lookup retries the loader if the frame is still registered, it still has no registered rows, and no replacement loader was installed.


### Settings read cache (internal)

The settings dialog opens a fresh, synchronous read scope when it builds rows or refreshes their state or values. Callbacks that run later, such as a dropdown selection handler, should resolve the current settings when invoked.

- `EditMode.internal:GetSettingsReadCache(owner)` returns a lazily created table for the owner in the active scope, or `nil` outside a scope. Use a stable, non-nil owner such as a local table or a resolver function. Key entries by any inputs that affect the lookup, such as the layout. Keep cache references within the current callback.
- `EditMode.internal:InvalidateSettingsReadCache(owner)` drops that owner's entries from the active scope and all of its enclosing scopes. It has no effect outside a scope. Invalidate when a write changes what the cached lookup would return, before any subsequent read of those settings.
- The library uses `EditMode.internal:WithSettingsReadScope(callback, ...)` to run a render in its own scope. A nested render gets empty caches and clears the enclosing scope's caches when it exits, including when it fails. The wrapper restores the previous scope and forwards the callback's return values or rethrows its error.

For example, use the cache in a checkbox's `get` callback. This example assumes `ResolveSettings(layout)` returns the current settings table for a layout.

```lua
local internal = EditMode.internal
local owner = {}

local function getShowTitle(layout)
    local cache = internal:GetSettingsReadCache(owner)
    if not cache then
        return ResolveSettings(layout).showTitle == true
    end

    local key = layout or false
    if cache[key] == nil then
        cache[key] = ResolveSettings(layout).showTitle == true
    end
    return cache[key]
end

local function setShowTitle(layout, value)
    ResolveSettings(layout).showTitle = value
    internal:InvalidateSettingsReadCache(owner)
end
```

### Settings navigation

[Run the navigation adapter example](navigation-adapter-example) to try categories and search with a complete Lua file. The [full adapter example](navigation-full-example) adds tabs, search-result highlighting and screenshots.

- `SetSettingsNavigationFactory(factory)` installs a library-wide factory for the shared settings dialog. The library calls `factory(dialog)` when it first needs an adapter and reuses the returned adapter until the factory changes. Pass `nil` to remove the factory.
- `SetFrameSettingsNavigation(frame, options)` opts a frame into navigation in Edit Mode. The library passes the options table to the adapter. Use `nil` or `false` to clear the frame’s opt-in. Navigation requires an installed factory.
- `ShowStandaloneSettingsDialog(frame, options)` uses `options.settingsNavigation` as its own navigation options table. Omit it or pass `false` to use the standard settings list. Standalone dialogs use this per-call setting independently of the Edit Mode frame registration.
- `OpenFrameSettings(frame, groupId?)` selects a registered frame while Edit Mode is active and combat lockdown is clear. It returns `true` when the dialog is shown for that frame. With the standard list, a matching collapsible group (by `id` or `name`) expands and the other groups collapse. With navigation, the adapter handles group focus. The return value reports whether the dialog opened, even if the group could not be focused. Reopening the selected frame keeps its dialog open and still processes group focus and pending settings changes. Selecting another participating addon frame closes the previous Edit Mode dialog.

The addon owns the navigation UI and state, including active tabs, scroll positions, and any persistence. Implement these methods on the adapter returned by the factory.

- `adapter:Activate(frame, options, title)` shows or updates the navigation UI. It can be called again when the dialog updates. Store the current `scopeKey` (`options.scopeKey` or the dialog mode, `"edit"` or `"standalone"`) and `stateKey` (`options.stateKey`) on the adapter. The dialog uses them to detect context changes. If you accept an `options.width` field, apply it with `dialog:SetWidth(width)` during activation. The adapter sets the navigation width, and the library restores the standard width when it returns to the standard list.
- `adapter:Queue()` schedules a refresh of the navigation UI. LibEQOL calls it for settings and button updates while navigation is active. The adapter manages refresh timing, including deferring work while its controls are in use.
- `adapter:Deactivate()` hides the adapter’s UI and releases its rows when the dialog closes, switches back to the standard list, or replaces the factory. Cancel or guard any pending refreshes.

Use `dialog:GetNavigationSettings()` for the settings table and count and `dialog:GetNavigationButtons()` for the registered buttons and applicable reset actions. An optional `adapter:ConfirmFrameReset()` can confirm the settings reset before calling `dialog:ResetSettings()`. Implement optional `adapter:FocusGroup(groupId)` for group requests on an already-open adapter. For a navigation-enabled frame whose dialog is still closed, `OpenFrameSettings` queues the group ID in `EditMode.internal.pendingNavigationFocus[frame]` for the adapter to consume and clear.

#### Independent settings views (internal)

`EditMode.internal:CreateSettingsView(parent)` creates a renderer with its own pooled rows. Set the parent width before calling `view:Render(settings, selection)`. Pass the current dialog selection if the rows need its frame context. Rendering replaces the previous rows, sizes the parent vertically, and returns a table keyed by each rendered setting definition. Use `view:IsSettingShown(setting)` to check a setting’s visibility for the active layout. Supply the rows for the active page and handle collapsible groups and buttons in the adapter. Call `view:Release()` to return the rows to that view’s pools.

## Edit Mode manager

The manager eye controls selection overlays across compatible instances. The visibility menu controls the actual frames or values registered below. Hovering over an enabled row highlights its visible, unsuppressed selection overlays. For an example, see [Cross-addon Edit Mode](cross-addon-edit-mode).

- `SetManagerTogglePanelMaxHeight(height)` – clamp panel height before the scrollbar appears.
- `AddManagerToggle(data)` – registers or replaces a checkbox by `data.id`. If omitted, the ID defaults to `data.name` or `data.label`. `AddManagerCheckbox(data)` is an alias.
- `AddManagerCategory(data)` – registers or updates a category by `data.id`, which defaults to its label.
- `RemoveManagerToggle(id)` – removes the registration and its in-memory toggle state. The host hides the panel when no participating instance has rows left.
- `RefreshManagerToggles()` – refreshes the visible panel synchronously, including checkbox values and enabled states. Use it when the panel needs to reflect external state changes immediately.

Registration changes take effect immediately. With the manager visible, automatic panel rebuilds are normally batched until the next frame. With the manager hidden, the panel rebuilds when it opens. The normal Edit Mode entry refresh runs before registered `enter` callbacks.

### Toggle schema
- `id` – unique string within the instance. Defaults to `name` or `label`. LibStub callers share IDs, so prefix both toggle and category IDs with your addon name.
- `addonName` – optional group label. Defaults to the panel configuration's `addonName`, then the addon that loaded this copy. Set it on each row when sharing a LibStub instance.
- `label` – visible text. Falls back to `name` or the ID.
- `frames` or `frame` – a frame, global name (string), or a list of them. A function can return any of these. Include the frame registered with `AddFrame` for hover highlighting, even when using a custom setter.
- `category` – string (e.g. `"Enhance QoL"` or a category id) or a table `{ id, label, sort }`. If the string matches an existing category id, its label/sort are reused; otherwise a new category with that label is created. If omitted, the row goes into the default "Other" category.

Optional fields:
- `get(layoutName, layoutIndex)` – returns `true/false` for current value (e.g. from saved variables).
- `set(layoutName, value, layoutIndex)` – applies the new value. Return `false` to reject the toggle.
- `isEnabled(layoutName, layoutIndex)` / `disabled(layoutName, layoutIndex)` – enable/disable the checkbox.
- `default` – initial value if no saved state exists.
- `applyDefault` – set to `false` to prevent the default from being applied immediately.
- `allowInCombat` – set to `true` to allow toggling while in combat (default is disabled in combat).

### Notes
- Without a setter the row changes frame visibility directly. A custom setter owns the update. Use `get` and `set` for persistent state.
- Categories disappear automatically once they have no visible toggles.

### Category schema
- `label` (string, required) – visible header text.
- `id` (string, optional) – internal key; defaults to `label`.
- `sort` (optional) – `"label"` or a comparator `function(a, b)`. The comparator receives entries `{ id, label, data, order }`.

### Example
```lua
EditMode:AddManagerCheckbox({
  id = "MyAddon_All",
  addonName = "MyAddon",
  label = "All unit frames",
  category = { id = "MyAddon_Units", label = "Unit Frames", sort = "label" },
  frames = { MyFrame, MyOtherFrame },
})
```

### Configure the manager toggle panel

`ConfigureManagerTogglePanel(options)` sets one configuration per instance. Pass `{}` to enable the menu button, search and bulk actions with default labels. Pass `nil` to clear the configuration. An unconfigured instance on its own displays the list automatically. A second LibEQOL instance contributing rows enables the menu on an unconfigured host. Addons using the same public LibStub copy share one instance.

The host controls the shared panel. Register rows with your own instance and set `data.addonName` for grouping. Only configure the panel if your addon owns that configuration.

| Option | Behavior |
| --- | --- |
| `addonName` | Default group name for this instance’s rows. A row’s own `addonName` takes precedence. |
| `title` | Panel header. Defaults to `"Edit Mode frames"`. |
| `menuTitle` | Menu tooltip title and optional header for multiple addon groups. The tooltip falls back to `title`, then `"Frame visibility"`. |
| `menuDescription` | Optional second line in the menu tooltip. |
| `menuIconTexture` | Texture path or file ID. Defaults to the `Gamepad_Ltr_Menu_32` atlas. |
| `showAll` | Label for the **Show all** button. |
| `hideAll` | Label for the **Hide all** button. |
| `getPosition()` | Return `{ point = "TOPLEFT", relativePoint = "TOPRIGHT", x = 8, y = 0 }` or `nil` for the default. The first point belongs to the panel and the second to the manager. Custom positions require `point`. Missing `relativePoint` defaults to `point`, and missing offsets default to zero. |
| `setPosition(point, relativePoint, x, y)` | Enables header dragging outside combat. A completed drag passes `"TOPLEFT", "TOPRIGHT", x, y`. Store all four values and return them from `getPosition()`. Existing center anchors remain valid but can shift as the manager changes height. |

The default panel aligns with the manager's top edge, 8 UI units to its right. Search matches literal text in row labels, category labels and addon names, ignoring case. Esc clears the filter and releases focus. Closing the menu clears the filter too.

**Show all** and **Hide all** apply to enabled rows across all participating instances, even when the list is collapsed. With a filter, only matching rows are affected. With zero matches the menu stays open and both actions are disabled. The actions respect combat restrictions, `isEnabled`, `disabled` and each row's setter.

The instance has one active configuration table. Replacing or clearing that table, hiding the panel during a drag, or releasing the drag in combat cancels the move and restores its starting anchors without calling `setPosition`.

## Callbacks
- `RegisterCallback(event, callback)` – `event` is `"enter"`, `"exit"`, `"layout"`, `"layoutadded"`, `"layoutdeleted"`, `"layoutrenamed"`, `"layoutduplicate"`, `"spec"`, or `"context"`.
  - `layout` callback receives `(layoutName, layoutIndex)`.
  - `layoutadded` receives `(addedLayoutIndex, activateNewLayout, isLayoutImported, layoutType, layoutName)`.
  - `layoutdeleted` receives `(deletedLayoutIndex, deletedLayoutName)`. The library uses the cached name from before the refresh.
  - `layoutrenamed` receives `(oldName, newName, layoutIndex)` with the UI index. Index shifts after deletion do not fire rename callbacks.
  - `layoutduplicate` receives `(addedLayoutIndex, duplicateIndices, isLayoutImported, layoutType, layoutName)`. All the indices are UI indices.
  - `spec` receives `(specIndex)` from `GetSpecialization()` (or nil if unavailable).
  - `context` receives `(generation, reason)` when the editor context is invalidated. For the updated layout name and index, use the `layout` callback. For the specialization index, use the `spec` callback.
- `GetContextGeneration()` – returns the current editor context generation. It starts at `0` and increments each time the context is invalidated. Capture this value when scheduling your own deferred editor work and compare it with the current generation before applying the result.
- `InvalidateContext(reason)` – advances the generation, discards pending settings work and interactions, and calls the `context` callbacks with the new generation and the supplied reason. The library invalidates automatically on Edit Mode entry (`"enter"`), exit (`"exit"`), an active layout name or index change (`"layout"`), and specialization changes (`"spec"`).
- `GetActiveLayoutName()` – returns the active Edit Mode layout.
- `GetActiveLayoutIndex()` – returns the active layout index.
- `GetLayouts()` – returns an array of `{ index, name, layoutType, isActive }` entries. The index includes the client’s preset layouts. The first custom layout is 4 on clients with a Gamepad preset and 3 on older clients. `isActive` is 1 for the active layout and 0 otherwise.
- `IsInEditMode()` – returns `true` when Edit Mode is open.

## SettingType values
Available via `EditMode.SettingType`:
- `Checkbox`
- `Dropdown`
- `SoundDropdown`
- `MultiDropdown`
- [`SortableList`](sortable-list)
- `Slider`
- `Input`
- `Color`
- `CheckboxColor`
- `DropdownColor`
- `Divider`
- `Collapsible`
- `Action`

### Action

Use `EditMode.SettingType.Action` to place a button inline with other rows in Edit Mode or standalone settings. Set `name` for the button label and `onClick(layoutName, layoutIndex)` for the action. The action uses the active layout name and index at click time. The callback owns any state changes.

Include a row like this in the table passed to `AddFrameSettings`.

```lua
{
    kind = EditMode.SettingType.Action,
    name = "Rebuild preview",
    tooltip = "Rebuild the preview for the active layout.",
    onClick = function(layoutName, layoutIndex)
        MyAddon:RebuildPreview(layoutName, layoutIndex)
    end,
}
```

- `isShown(layoutName, layoutIndex)` hides the row when it returns `false`. If omitted, `hidden(layoutName, layoutIndex)` hides the row when it returns `true`.
- `isEnabled(layoutName, layoutIndex)` disables the button when it returns `false`. If omitted, `disabled(layoutName, layoutIndex)` disables it when it returns `true`.
- A nonempty `tooltip` string sets the hover text.

The library checks visibility and availability again before invoking the callback. A click is ignored in combat, when the button is hidden or disabled, or when the interaction belongs to a stale settings row or editor context. After an accepted click, the library queues a settings refresh. When the row returns to its pool, the library clears its click and tooltip handlers.
