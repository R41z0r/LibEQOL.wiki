# Keybind (Settings)

Keybinding row using Blizzard’s keybind template.

Required:
- `bindingIndex` – integer index returned by `GetBindingIndex("BINDING_NAME")` or a direct index.

Options:
- `searchtags`, `parent`, `parentCheck`.

Example:
```lua
SettingsLib:CreateKeybind(cat, {
    bindingIndex = GetBindingIndex("MYADDON_ACTION"), -- e.g., "BINDING_NAME_MYADDON_ACTION"
    searchtags = { "key", "hotkey" },
})
```
