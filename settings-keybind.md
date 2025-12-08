# Keybind (Settings)

Keybinding row using Blizzard’s keybind template.

Required:
- `bindingIndex` – integer index returned by `GetBindingIndex("BINDING_NAME")` or a direct index.

Options:
- `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling (parent is another initializer; `parentCheck` is a bool or function returning true to enable/show).
- `isEnabled` (bool/function) for an extra enable rule; ignored when `parentCheck` is present.
- `parentSection`/`expandWith` to inherit visibility from an expandable section.

Example:
```lua
SettingsLib:CreateKeybind(cat, {
    bindingIndex = GetBindingIndex("MYADDON_ACTION"), -- e.g., "BINDING_NAME_MYADDON_ACTION"
    searchtags = { "key", "hotkey" },
    parent = parentInitializer,
    parentCheck = function() return MyDB.enabled end,
    isEnabled = function() return not InCombatLockdown() end,
})
```
