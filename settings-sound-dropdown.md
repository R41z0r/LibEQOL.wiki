# Sound Dropdown

Single-select dropdown with preview support. Accepts static options, a dynamic `optionfunc`, and integrates with LibSharedMedia (if available) by default. Supply `soundResolver` to override how values resolve to sound files.

Required:
- `key`, `name` (or `text`)
- `prefix` **or** `variable` (or set a global prefix via `SetVariablePrefix`, deprecated).
- `values`/`options` (array or key/value map) **or** `optionfunc()` (falls back to LibSharedMedia “sound” list when omitted).
- `get` / `set` for the stored option value. `default` optional; `varType` defaults to `String` unless overridden.

Options:
- `soundResolver(value)` → path or file ID (override the built-in LSM lookup).
- `previewSoundFunc(value, widget)` → custom preview handler; otherwise it calls `PlaySoundFile` with the resolved path or file data ID. To preview a sound kit ID, call `PlaySound` from this callback.
- `playbackChannel` (string, e.g. `"Master"`) or `getPlaybackChannel()`.
- `callback(value, option)` fires after selection.
- Ordering for map-style `values`: use `order = { "Key1", "Key2", ... }`; remaining entries are appended.
- UI tweaks: `placeholderText` (default “None”), `previewTooltip` (default “Preview”), `menuHeight` (default 200), `frameWidth`/`frameHeight` (defaults 280/26). Preview button offset is nudged +3px by default; dropdown width is derived from `frameWidth` minus the preview button (~30px); set `frameWidth` to tune it.
- Standard fields: `searchtags`, `parent`, `parentCheck`, `isEnabled`, `parentSection`/`expandWith`.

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
    prefix = "MyAddon_",
    callback = function(value) print("Selected sound:", value) end,
    parent = parentInitializer, -- optional: hide/disable with another control
    parentCheck = function() return MyDB.alertsEnabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
