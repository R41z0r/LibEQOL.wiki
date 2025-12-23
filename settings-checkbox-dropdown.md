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
- Per-option tooltip and flags: for `dropdownValues`/`dropdownOptions`, table entries may include `tooltip` (or `desc`/`description`) plus `disabled`, `warning`, `recommend`, and `onEnter` (forwarded to Blizzard's option handling).
- `dropdownSelectionText(value, optionData?)` to override the selection text renderer. Receives the option’s `value` (first arg) and the raw option table as second arg.

Shared options:
- `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling off another initializer or predicate.
- `isEnabled` (bool/function) for an extra enable rule (ignored when `parentCheck` is present).
- `parentSection`/`expandWith` to inherit visibility from an expandable section.
- `notify` (checkbox) and `dropdownNotify` (dropdown) to call `Settings.NotifyUpdate(...)` on change. Tags are auto-prefixed with your current prefix.

Returns `(initializer, checkboxSetting, dropdownSetting)`.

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

Parenting other controls:
- Blizzard’s `SettingsCheckboxDropdownControlTemplate` does **not** implement `GetSetting` yet, so child rows cannot use it as a `parent` until you supply that method yourself.
- Override `GetSetting` to return the checkbox setting (second return value), or build a tiny proxy initializer that exposes `GetSetting`.

```lua
-- Capture the checkbox setting so it can drive child rows
local alerts, cbSetting = SettingsLib:CreateCheckboxDropdown(cat, {
    key = "UseWhisperSound",
    name = "Use custom whisper sound",
    default = true,
    get = function() return addon.variables.testData or false end,
    set = function(v) addon.variables.testData = v end,
    desc = "Enable a custom sound for whispers.",
    prefix = "MyAddon_",

    dropdownKey = "WhisperSound",
    dropdownName = "Whisper sound",
    dropdownValues = { Bell = "Bell", Whisper = "Whisper", RaidWarning = "Raid Warning" },
    dropdownDefault = "Bell",
    dropdownGet = function() return "Bell" end,
    dropdownSet = function(v) end,
    dropdownDesc = "Select the sound played on incoming whispers.",
    dropdownOrder = { "Bell", "Whisper", "RaidWarning" },
})

-- Required until Blizzard adds GetSetting to the template
alerts.GetSetting = function(self)
    return self.data.cbSetting or cbSetting
end

-- Now other rows can depend on the checkbox+dropdown initializer
SettingsLib:CreateSlider(cat, {
    key = "Opacity",
    name = "Opacity",
    min = 0.1,
    max = 1,
    step = 0.05,
    default = 1,
    get = function() return addon.variables.testDataSlider or 0.5 end,
    set = function(value) addon.variables.testDataSlider = value end,
    formatter = function(value) return string.format("%d%%", value * 100) end,
    prefix = "MyAddon_",
    parent = alerts,
    parentCheck = function() return cbSetting:GetValue() == true end,
})

-- Alternative: build a minimal proxy instead of mutating the initializer
local fakeInitializer = {
    GetSetting = function()
        return cbSetting
    end,
}
SettingsLib:CreateSlider(cat, {
    key = "Opacity",
    name = "Opacity",
    min = 0.1,
    max = 1,
    step = 0.05,
    default = 1,
    get = function() return addon.variables.testDataSlider or 0.5 end,
    set = function(value) addon.variables.testDataSlider = value end,
    formatter = function(value) return string.format("%d%%", value * 100) end,
    prefix = "MyAddon_",
    parent = fakeInitializer,
    parentCheck = function() return cbSetting:GetValue() == true end,
})
```
