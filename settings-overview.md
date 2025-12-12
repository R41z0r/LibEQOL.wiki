# Settings Mode overview

Helpers for the Blizzard Settings UI. `LibEQOLSettingsMode-1.0` registers categories and rows without copying Blizzard templates, and keeps the API surface small and data-driven.

- **When to use:** You want to add options to the Settings UI (not the Edit Mode frame). Pairs well with the Edit Mode module but is completely independent.
- **Requirements:** Retail WoW 10.0+, `LibStub`. Ship `LibEQOL` as a standalone addon or embedded under `libs/`. Pass `prefix` or `variable` on every Settings-backed control (or call `SetVariablePrefix` once — deprecated) or registration will error.
- **Highlights:** category/subcategory registration, per-addon prefixes for proxy settings, built-in widgets (checkbox, slider, dropdown, scroll dropdown, multi dropdown, sound dropdown, color overrides panel, buttons, keybinds), composites (checkbox+dropdown, checkbox+slider, checkbox+button), search tags, parent gating, `notify` hooks, and optional "New" badges via a resolver.
- **Composite:** Checkbox+Dropdown row helper (uses Blizzard’s combined template).
- **Entry point:** `local SettingsLib = LibStub("LibEQOLSettingsMode-1.0")` (also exposed via `LibEQOL.SettingsMode` if the umbrella is loaded).
- **Embedding tip:** To avoid “Deferred XML Node … already exists” when multiple addons embed the lib, the packager suffixes template names with `@project-abbreviated-hash@` (BigWigs packager replaces this automatically). No manual action needed when you ship the packaged zip.

To add “New” badges, register a resolver (per-prefix is recommended):
- Per-prefix resolver: `SettingsLib:SetNewTagResolverForPrefix("MyAddon_", function(token, tag, categoryID, prefix) ... end)`

Categories call the resolver with `(token, tag, categoryID, prefix)` where `token` is `newTagID` (prefixed) or `categoryID`. Controls call the resolver with `setting.variable`.
```lua
SettingsLib:SetNewTagResolverForPrefix("MyAddon_", function(idOrToken, tag, categoryID, prefix)
    return MyNewFlags[idOrToken] or (tag and MyNewFlags[tag]) == true
end)
```

Prefixing: set a unique prefix for your addon once (required, before registering controls) or pass `prefix`/`variable` on individual controls. The library refuses to change the prefix after it’s set; use per-control `prefix` if you need multiple namespaces.

See [Getting started](settings-getting-started) for a minimal flow and [Controls](settings-controls) for full signatures. Widget-specific details live under the Settings Mode section in the sidebar.
