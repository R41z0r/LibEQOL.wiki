# Controls

API surface for `LibEQOLSettingsMode-1.0`. All controls accept:
- `parent` / `parentCheck` – gate visibility/enabling off another initializer or predicate.
- `isEnabled` – predicate (or bool) passed into `AddModifyPredicate`; ignored when `parentCheck` is present. Lets you disable the row when it returns `false` without wiring a parent.
- `searchtags` – improves Settings search.
- `notify` – call `Settings.NotifyUpdate(tag)` when the value changes. If `notify = true`, the setting’s variable is used; otherwise pass a custom tag. You can also call `SettingsLib:AttachNotify(settingOrInitializer, tag)` manually.
  - Tags are auto-prefixed with your current prefix when missing.

## Categories
- `CreateRootCategory(name, sort?, newTagID?)` – registers the top-level AddOn category. Defaults to alphabetical sort. `newTagID` is passed to your `SetNewTagResolver` as the second argument.
- `CreateCategory(parentCategory, name, sort?, newTagID?)` – registers a subcategory under `parentCategory` (or the root if omitted). `newTagID` is passed to your resolver.
- `SetVariablePrefix(prefix)` – prefix used when proxy settings are registered (defaults to `LibEQOLSettings_...`; set a unique one per addon before creating controls).
- `SetNewTagResolver(function(idOrVar, tag?) -> bool)` – decide whether to show the “New” badge on categories/controls (receives category ID or setting variable; for categories also the optional `newTagID` you passed in).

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
    desc = "Toggle the title text.",
    notify = "EQOL_ShowTitleChanged",
    prefix = "MyAddon_", -- optional per-control override (else uses SetVariablePrefix)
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
    formatter = function(value) return string.format("%.2fx", value) end,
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
})
```

### Multi Dropdown
Checkbox menu with summary text. See [Settings Multi Dropdown](settings-multi-dropdown) for full notes.

### Sound Dropdown
Single-select with preview. See [Settings Sound Dropdown](settings-sound-dropdown) for full notes.

### Color Overrides
List of swatches with reset/default support. See [Settings Color Overrides](settings-color-overrides).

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

## Utility controls
- `CreateHeader(cat, text|table)` – see [Button / Text / Header](settings-button). Table form supports `name`, `searchtags`, `parent`, `parentSection`/`expandWith`, etc.
- `CreateText(cat, text|table)` – hint line with small text styling (see [Button / Text / Header](settings-button)). Table form supports the same optional fields as `CreateHeader`.
- `CreateButton(cat, { text, func|click, desc?, searchtags? })` – uses the Settings button template (see [Button / Text / Header](settings-button)).
- `CreateKeybind(cat, { bindingIndex, key?, name?, desc?, searchtags? })` – see [Keybind](settings-keybind).

## Notes
- `values` tables can be arrays (`{ { text = "...", value = "Key" }, ... }`) or key/value maps (`{ VALUE = "Label", ... }`); plain strings/numbers are accepted.
- `optionfunc` may return the values table dynamically.
- `varType` defaults based on the `default` type (number/boolean/string).
- Sliders support `formatter(value)` for the right-hand label.
- To trigger downstream updates, set `notify` on the control data or call `SettingsLib:AttachNotify(settingOrInitializer, "YourTag")`.
- All controls accept `parentSection`/`expandWith` to inherit visibility from an expandable section.
