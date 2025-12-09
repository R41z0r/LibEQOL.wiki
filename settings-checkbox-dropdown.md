# Checkbox + Dropdown (Settings)

Single-row control with a checkbox and a dependent dropdown, using Blizzard’s `SettingsCheckboxDropdownControlTemplate`.

Required:
- `key` – checkbox setting key.
- `dropdownKey` – dropdown setting key.
- `prefix` **or** `variable` for each setting (or `dropdownPrefix`/`dropdownVariable` for the dropdown). Global `SetVariablePrefix` still works but is deprecated.
- `dropdownValues`/`dropdownOptions` (map or array) or `dropdownOptionfunc()` (called when the menu builds).
- `dropdownGet`/`dropdownSet` (value setter/getter). Checkbox uses `get`/`set`.

Checkbox fields:
- `name`/`text`/`cbLabel` for the checkbox label (also row label).
- `default`, `get`, `set`.
- `desc`/`tooltip` for the checkbox tooltip.

Dropdown fields:
- `dropdownName`/`dropdownLabel` for the dropdown label.
- `dropdownDefault` (optional).
- `dropdownVarType` (defaults from `dropdownDefault` type: number→`Number`, boolean→`Boolean`, else `String`).
- `dropdownValues`/`dropdownOptions` (map or array) or `dropdownOptionfunc` (called once at init).
- `dropdownOrder` to order map-style values.
- `dropdownDesc`/`dropdownTooltip` for the dropdown tooltip.
- `dropdownSelectionText(value, optionData?)` to override the selection text renderer. Receives the option’s `value` (first arg) and the raw option table as second arg.

Shared options:
- `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling off another initializer or predicate.
- `isEnabled` (bool/function) for an extra enable rule (ignored when `parentCheck` is present).
- `parentSection`/`expandWith` to inherit visibility from an expandable section.
- `notify` (checkbox) and `dropdownNotify` (dropdown) to call `Settings.NotifyUpdate(...)` on change. Tags are auto-prefixed with your current prefix.

Example:
```lua
local alerts = SettingsLib:CreateCheckboxDropdown(cat, {
    -- Checkbox
    key = "UseWhisperSound",
    name = "Use custom whisper sound",
    default = true,
    get = function() return MyDB.useWhisperSound end,
    set = function(v) MyDB.useWhisperSound = v end,
    desc = "Enable a custom sound for whispers.",
    prefix = "MyAddon_",

    -- Dropdown
    dropdownKey = "WhisperSound",
    dropdownName = "Whisper sound",
    dropdownValues = { Bell = "Bell", Whisper = "Whisper", RaidWarning = "Raid Warning" },
    dropdownDefault = "Bell",
    dropdownGet = function() return MyDB.whisperSound end,
    dropdownSet = function(v) MyDB.whisperSound = v end,
    dropdownDesc = "Select the sound played on incoming whispers.",
    dropdownOrder = { "Bell", "Whisper", "RaidWarning" },
})
```
