# Controls

API surface for `LibEQOLSettingsMode-1.0`. All controls accept:
- `prefix` **or** `variable` for Settings-backed controls (checkbox, slider, dropdown, multi dropdown, sound dropdown). Required unless you called `SetVariablePrefix` earlier (deprecated); otherwise registration errors. `prefix` is prepended to `key` to form the setting variable.
- `parent` / `parentCheck` – gate visibility/enabling off another initializer or predicate.
- `isEnabled` – predicate (or bool) passed into `AddModifyPredicate`; ignored when `parentCheck` is present. Lets you disable the row when it returns `false` without wiring a parent.
- `searchtags` – improves Settings search.
- `notify` – call `Settings.NotifyUpdate(tag)` when the value changes. If `notify = true`, the setting’s variable is used; otherwise pass a custom tag. You can also call `SettingsLib:AttachNotify(settingOrInitializer, tag)` manually.
  - Tags are auto-prefixed with your current prefix when missing.

Examples that reference `parent = alerts` assume you created a parent initializer first, e.g. `local alerts = SettingsLib:CreateCheckbox(cat, { key = "AlertsEnabled", name = "Enable alerts" })`.

## Categories
- `CreateRootCategory(name, sort?, newTagID?, prefix?)` – registers the top-level AddOn category. Defaults to alphabetical sort. `newTagID` is passed to your `SetNewTagResolver` as the second argument. Optional `prefix` overrides the active prefix for this category’s tags/badges.
- `CreateCategory(parentCategory, name, sort?, newTagID?, prefix?)` – registers a subcategory under `parentCategory` (or the root if omitted). `newTagID` is passed to your resolver. Optional `prefix` overrides the active prefix for this category.
- `SetVariablePrefix(prefix)` – deprecated (will be removed); still sets the default prefix for now. Prefer passing `data.prefix` (or `data.variable`) per control. One of these is required.
- `SetNewTagResolverForPrefix(prefix, function(idOrVar, tag?, categoryID?, prefix?) -> bool)` – decide whether to show the “New” badge on categories/controls for a given prefix (receives category ID or setting variable; for categories also the optional `newTagID` you passed in). Legacy `SetNewTagResolver` is deprecated.

## Core controls

### Checkbox
[Docs: Settings Checkbox](settings-checkbox)
```lua
SettingsLib:CreateCheckbox(cat, {
    key = "ShowTitle",
    name = "Show title",
    default = true,
    get = function() return MyDB.showTitle end,
    set = function(value) MyDB.showTitle = value end,
    prefix = "MyAddon_",      -- or variable = "MyAddon_ShowTitle"
    desc = "Toggle the title text.",
    notify = "EQOL_ShowTitleChanged",
    parent = alerts,                              -- optional: hide/disable with this parent initializer
    parentCheck = function() return MyDB.foo end, -- optional: predicate to decide if enabled/shown; defaults to parent state
    isEnabled = function() return true end,       -- optional: additional enable predicate (ignored if parentCheck is set)
})
```

### Slider
[Docs: Settings Slider](settings-slider)
```lua
SettingsLib:CreateSlider(cat, {
    key = "Scale",
    name = "Scale",
    min = 0.5, max = 2, step = 0.05,
    default = 1,
    get = function() return MyDB.scale end,
    set = function(value) MyDB.scale = value end,
    prefix = "MyAddon_",
    formatter = function(value) return string.format("%.2fx", value) end,
    parent = alerts,            -- optional: hide/disable with parent
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```

### Input
[Docs: Settings Input](settings-input)
```lua
SettingsLib:CreateInput(cat, {
    key = "ExportString",
    name = "Export string",
    get = function() return MyDB.exportString end,
    set = function(value) MyDB.exportString = value end,
    readOnly = true,
    selectAllOnFocus = true,
    multiline = true,
    multilineHeight = 80,
    prefix = "MyAddon_",
})
```

### Dropdown
[Docs: Settings Dropdown](settings-dropdown)
```lua
SettingsLib:CreateDropdown(cat, {
    key = "Profile",
    name = "Profile",
    default = "Default",
    optionfunc = function()
        return { Default = "Default", Raid = "Raid", Solo = "Solo" }
    end,
    get = function() return MyDB.profile end,
    set = function(value) MyDB.profile = value end,
    prefix = "MyAddon_",
	parent = alerts,            -- optional: hide/disable with parent
	parentCheck = function() return MyDB.enabled end,
	isEnabled = function() return true end,
})
```

### Scroll Dropdown
[Docs: Settings Scroll Dropdown](settings-scroll-dropdown)
```lua
SettingsLib:CreateScrollDropdown(cat, {
    key = "Profile",
    name = "Profile",
    default = "Default",
    values = { Default = "Default", Raid = "Raid", Solo = "Solo" },
    height = 220, -- scrollable menu
    get = function() return MyDB.profile end,
    set = function(value) MyDB.profile = value end,
    prefix = "MyAddon_",
})
```

### Checkbox + Dropdown (one row)
[Docs: Settings Checkbox + Dropdown](settings-checkbox-dropdown)
```lua
SettingsLib:CreateCheckboxDropdown(cat, {
    key = "UseWhisperSound",
    name = "Use custom whisper sound",
    default = true,
    get = function() return MyDB.useWhisperSound end,
    set = function(v) MyDB.useWhisperSound = v end,
    prefix = "MyAddon_",

    dropdownKey = "WhisperSound",
    dropdownName = "Whisper sound",
    dropdownValues = { Bell = "Bell", Whisper = "Whisper" },
    dropdownDefault = "Bell",
    dropdownGet = function() return MyDB.whisperSound end,
    dropdownSet = function(v) MyDB.whisperSound = v end,
})
```

### Checkbox + Slider (one row)
[Docs: Settings Checkbox + Slider](settings-checkbox-slider)
```lua
SettingsLib:CreateCheckboxSlider(cat, {
    key = "UseOpacity",
    name = "Use custom opacity",
    default = true,
    get = function() return MyDB.useOpacity end,
    set = function(v) MyDB.useOpacity = v end,
    prefix = "MyAddon_",

    sliderKey = "Opacity",
    sliderName = "Opacity",
    sliderMin = 0.1,
    sliderMax = 1,
    sliderStep = 0.05,
    sliderDefault = 0.8,
    sliderGet = function() return MyDB.opacity end,
    sliderSet = function(v) MyDB.opacity = v end,
    sliderFormatter = function(v) return string.format("%d%%", v * 100) end,
})
```

### Checkbox + Button (one row)
[Docs: Settings Checkbox + Button](settings-checkbox-button)
```lua
SettingsLib:CreateCheckboxButton(cat, {
    key = "EnablePurge",
    name = "Enable purge cleanup",
    default = false,
    get = function() return MyDB.enablePurge end,
    set = function(v) MyDB.enablePurge = v end,
    prefix = "MyAddon_",

    buttonText = "Run purge now",
    buttonClick = function() MyAddon_RunPurge() end,
    clickRequiresSet = true, -- button only active when checkbox is checked
})
```

### Multi Dropdown
Checkbox menu with summary text. Supports `parent`, `parentCheck`, and `isEnabled` like other controls. See [Settings Multi Dropdown](settings-multi-dropdown) for full notes.
```lua
SettingsLib:CreateMultiDropdown(cat, {
    key = "Roles",
    name = "Roles",
    values = { { text = "Tank", value = "TANK" }, { text = "Healer", value = "HEALER" }, { text = "DPS", value = "DPS" }, },
    getSelection = function() return MyDB.roles end,
    setSelection = function(selection) MyDB.roles = selection end,
    prefix = "MyAddon_",
    parent = alerts,
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```

### Sound Dropdown
Single-select with preview. Supports `parent`, `parentCheck`, and `isEnabled`. See [Settings Sound Dropdown](settings-sound-dropdown) for full notes.
```lua
SettingsLib:CreateSoundDropdown(cat, {
    key = "Sound",
    name = "Alert sound",
    values = { "ReadyCheck", "RaidWarning", 567482 },
    get = function() return MyDB.sound end,
    set = function(value) MyDB.sound = value end,
    prefix = "MyAddon_",
    playbackChannel = "Master",
    parent = alerts,
    parentCheck = function() return MyDB.alertsEnabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```

### Color Overrides
List of swatches with reset/default support. Accepts the same dependency fields (`parent`, `parentCheck`, `isEnabled`). Supports `hasOpacity` to surface the alpha slider. See [Settings Color Overrides](settings-color-overrides).

### Sortable List
Ordered list row with up/down controls, drag-and-drop reordering, drop highlight, floating drag text preview, optional delete, and optional Add menu. See [Settings Sortable List](settings-sortable-list).
```lua
SettingsLib:CreateSortableList(cat, {
    name = "Colors",
    getItems = function() return MyDB.colorOrder end,
    setItems = function(items) MyDB.colorOrder = items end,
    addOptions = {
        { value = "class", label = "Class Colors" },
        { value = "reaction", label = "Reaction" },
    },
    dragGhost = true,
    dropHighlightColor = { 0.2, 0.7, 0.2, 0.28 },
})
```

### Expandable Section
Collapsible group header. Pass `parentSection` (or `expandWith`) into child controls to tie their `ShownPredicate` to the section state.
```lua
local section = SettingsLib:CreateExpandableSection(cat, {
    name = "Advanced",
    expanded = true,          -- default
    colorizeTitle = true,     -- optional: use highlight/disabled swap; otherwise stays default yellow
})

SettingsLib:CreateCheckbox(cat, {
    key = "AdvancedToggle",
    name = "Enable advanced",
    parentSection = section,  -- hides with the section
})
```
While the Settings search box has text, sections are treated as expanded so matches stay visible.

## Dependencies and gating
- `parent` – pass another initializer to hide/disable this control alongside the parent (Blizzard Settings handles the linkage). Use when a child should only show while a checkbox is on-screen.
- `parentCheck` – optional bool/function used with `parent` to decide whether the child is enabled/shown (e.g. `function() return MyDB.alertsEnabled end`). If omitted, the parent’s state drives the child.
- `isEnabled` – predicate (or bool) routed into `AddModifyPredicate`; disables the row when false (no hiding). Ignored when `parentCheck` is present.
- `parentSection` / `expandWith` – tie a row to an expandable section (see `CreateExpandableSection`).

Example: child dropdown only when the toggle is visible and active; also disabled in combat:
```lua
local alerts = SettingsLib:CreateCheckbox(cat, {
    key = "AlertsEnabled",
    name = "Enable alerts",
    default = true,
    get = function() return MyDB.alertsEnabled end,
    set = function(v) MyDB.alertsEnabled = v end,
})

SettingsLib:CreateSoundDropdown(cat, {
    key = "AlertSound",
    name = "Alert sound",
    values = { "ReadyCheck", "RaidWarning", 567482 },
    get = function() return MyDB.sound end,
    set = function(v) MyDB.sound = v end,
    parent = alerts,                               -- hide/disable with the toggle
    parentCheck = function() return MyDB.alertsEnabled end, -- only enabled when toggle is true
    isEnabled = function() return not InCombatLockdown() end, -- additional disable rule
})
```

## Utility controls
- `CreateHeader(cat, text|table)` – see [Button / Text / Header](settings-button). Table form supports `name`, `searchtags`, `parent`, `parentSection`/`expandWith`, etc.
- `CreateText(cat, text|table)` – hint line with small text styling (see [Button / Text / Header](settings-button)). Table form supports the same optional fields as `CreateHeader`.
- `CreateButton(cat, { text, func|click, desc?, searchtags? })` – uses the Settings button template (see [Button / Text / Header](settings-button)).
- `CreateKeybind(cat, { bindingIndex, key?, name?, desc?, searchtags? })` – see [Keybind](settings-keybind).

## Notes
- `values` tables can be arrays (`{ { text = "...", value = "Key" }, ... }`) or key/value maps (`{ VALUE = "Label", ... }`); plain strings/numbers are accepted.
- Option tables may include `tooltip` (or `desc`/`description`) plus `disabled`, `warning`, `recommend`, and `onEnter` for Blizzard-style option handling and subtooltips.
- `optionfunc` may return the values table dynamically.
- `varType` defaults based on the `default` type (number/boolean/string).
- Sliders support `formatter(value)` for the right-hand label.
- To trigger downstream updates, set `notify` on the control data or call `SettingsLib:AttachNotify(settingOrInitializer, "YourTag")`.
- All controls accept `parentSection`/`expandWith` to inherit visibility from an expandable section.
