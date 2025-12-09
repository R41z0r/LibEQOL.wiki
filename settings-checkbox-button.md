# Checkbox + Button (Settings)

Single-row control with a checkbox and an adjacent button, using Blizzard’s `SettingsCheckboxWithButtonControlTemplate`.

Required:
- `key` – checkbox setting key.
- `prefix` **or** `variable` (or call `SetVariablePrefix` globally; deprecated).
- `buttonClick` (or `click`) – function for the button.

Checkbox fields:
- `name`/`text`/`cbLabel` for the checkbox label (also row label).
- `default`, `get`, `set`.

Button fields:
- `buttonText`/`buttonLabel`/`button` for the button text.
- `clickRequiresSet`/`buttonRequiresChecked` to disable the button unless the checkbox is checked.

Shared options:
- `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling off another initializer or predicate.
- `isEnabled` (bool/function) for an extra enable rule (ignored when `parentCheck` is present).
- `parentSection`/`expandWith` to inherit visibility from an expandable section.
- `notify` to call `Settings.NotifyUpdate(...)` on change (tag auto-prefixed).

Example:
```lua
SettingsLib:CreateCheckboxButton(cat, {
    key = "EnablePurge",
    name = "Enable purge cleanup",
    default = false,
    get = function() return MyDB.enablePurge end,
    set = function(v) MyDB.enablePurge = v end,
    prefix = "MyAddon_",

    buttonText = "Run purge now",
    buttonClick = function()
        MyAddon_RunPurge()
    end,
    clickRequiresSet = true, -- button only active when checkbox is checked
})
```
