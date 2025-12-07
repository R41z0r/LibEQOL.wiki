# Sound Dropdown

Single-select dropdown with preview support. Accepts static options, a dynamic `optionfunc`, and integrates with LibSharedMedia (if available) via `soundResolver`.

Required:
- `key`, `name`
- `values`/`options` (array or key/value map) **or** `optionfunc()`
- `get` / `set` (value is a string or numeric sound ID)

Options:
- `soundResolver(value)` → path or file ID (override the built-in LSM lookup).
- `previewSoundFunc(value)` → custom preview handler; otherwise the mixin plays the resolved sound.
- `playbackChannel` (string, e.g. `"Master"`) or `getPlaybackChannel(value)`.
- UI tweaks: `placeholderText`, `previewTooltip`, `menuHeight`, `frameWidth`, `frameHeight`, `dropdownTemplate`, `dropdownAnchors`, `previewButtonAnchor`, `previewWidth`, `previewIconTexture`/`previewIconAtlas`.
- `callback(value, option)` fires after selection.
- Ordering for map-style `values`: use `order = { "Key1", "Key2", ... }`; remaining entries are appended.
- Standard fields: `searchtags`, `parent`, `parentCheck`, `isEnabled`.

Example:
```lua
local function resolveLSMSound(value)
    local LSM = LibStub("LibSharedMedia-3.0", true)
    if LSM then return LSM:Fetch("sound", value, true) end
end

SettingsLib:CreateSoundDropdown(category, {
    key = "AlertSound",
    name = "Alert sound",
    values = { "RaidWarning", "ReadyCheck", "PVPFlagTaken" },
    get = function() return MyDB.sound end,
    set = function(value) MyDB.sound = value end,
    soundResolver = resolveLSMSound,
    playbackChannel = "Master",
    callback = function(value) print("Selected sound:", value) end,
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.alertsEnabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
