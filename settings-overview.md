# Settings Mode overview

Helpers for the Blizzard Settings UI. `LibEQOLSettingsMode-1.0` registers categories and rows without copying Blizzard templates, and keeps the API surface small and data-driven.

- **When to use:** You want to add options to the Settings UI (not the Edit Mode frame). Pairs well with the Edit Mode module but is completely independent.
- **Requirements:** Retail WoW 10.0+, `LibStub`. Ship `LibEQOL` as a standalone addon or embedded under `libs/`.
- **Highlights:** category/subcategory registration, proxy settings with a prefix, built-in widgets (checkbox, slider, dropdown, multi dropdown, sound dropdown, color overrides panel, buttons, keybinds), search tags, parent gating, `notify` hooks, and optional "New" badges via a resolver.
- **Entry point:** `local SettingsLib = LibStub("LibEQOLSettingsMode-1.0")` (also exposed via `LibEQOL.SettingsMode` if the umbrella is loaded).

To add “New” badges, provide a resolver once:
```lua
SettingsLib:SetNewTagResolver(function(idOrVar)
    return MyNewFlags[idOrVar] == true
end)
```

See [Getting started](settings-getting-started) for a minimal flow and [Controls](settings-controls) for full signatures. Widget-specific details live under the Settings Mode section in the sidebar.
