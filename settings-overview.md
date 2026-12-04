# Settings Mode overview

Helpers for the Blizzard Settings UI. `LibEQOLSettingsMode-1.0` registers categories and rows without copying Blizzard templates, and keeps the API surface small and data-driven.

- **When to use:** You want to add options to the Settings UI (not the Edit Mode frame). Pairs well with the Edit Mode module but is completely independent.
- **Requirements:** WoW Retail or WoW Forever (supported in LibEQOL 25 and later), and `LibStub`. Ship `LibEQOL` as a standalone addon or embedded under `libs/`. Pass `prefix` or `variable` on every Settings-backed control (or call `SetVariablePrefix` once — deprecated) or registration will error.
- **Highlights:** category/subcategory registration, per-addon prefixes for proxy settings, built-in widgets (checkbox, slider, dropdown, scroll dropdown, multi dropdown, sound dropdown, input, sortable lists, color overrides panel, buttons, keybinds), composites (checkbox+dropdown, checkbox+slider, checkbox+button), search tags, parent gating, `notify` hooks, category lookups by name/ID, and optional "New" badges via a resolver.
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

Categories default to Vertical Layout. [Canvas layout](settings-getting-started#optional-canvas-layout) is an opt-in workaround for the Discord error in Blizzard’s global Options search.

Category helpers (Blizzard misses these):
- `SettingsLib:GetCategoryByName(name[, fuzzyOrOpts])` – returns a category from Blizzard’s Settings panel by name. Caches results and refreshes from `SettingsPanel:GetAllCategories()` when called. Pass `true` for fuzzy lookup (case-insensitive + normalized substring), or `{ fuzzy = true, multiple = true }` to get an array of all fuzzy matches.
- `SettingsLib:GetCategoryByID(id)` – returns a category by ID (numeric or string). Also caches and accepts either representation of the ID.
- `SettingsLib:FindCategory(query[, opts])` – fuzzy search that returns only `{ name, id }` for matches. Defaults to fuzzy + all matches. Set `opts.fuzzy = false` for exact match, `opts.multiple = false` for the best match only.

Both helpers work for categories registered through the lib and any Blizzard/external categories the panel exposes.

See [Getting started](settings-getting-started) for a minimal flow and [Controls](settings-controls) for full signatures. Widget-specific details live under the Settings Mode section in the sidebar.
