# Scroll Dropdown (Settings)

Single-select dropdown with an opt-in scrollable menu for long option lists. Uses the `LibEQOL_ScrollDropdownTemplate` mixin.

Required:
- `key`, `name` (or `text`)
- `prefix` **or** `variable` (or set a global prefix via `SetVariablePrefix`, deprecated).
- `values`/`options` (array or key/value map) **or** `optionfunc()`
- `get()`, `set(value)`; `default` is optional (used for reset tracking and varType inference).

Options:
- `varType` (defaults from the type of `default`: number → `Number`, boolean → `Boolean`, else `String`).
- `desc`, `searchtags`.
- `parent` / `parentCheck`, `isEnabled`, `parentSection`/`expandWith`.
- `customText` / `customDefaultText` to override the placeholder when no value is selected (defaults to empty).
- `height` (alias `menuHeight`) to force a scrollable menu when you have many entries.
- `generator(owner, rootDescription, data)` to build a fully custom menu (scrolling still applies when `height` is set).
- `callback(value, option)` fires after selecting an entry (receives the selected value and option table).
- `notify` to call `Settings.NotifyUpdate(...)` on change.

Example:
```lua
SettingsLib:CreateScrollDropdown(cat, {
    key = "Profile",
    name = "Profile",
    default = "Default",
    values = { Default = "Default", Raid = "Raid", Solo = "Solo" },
    height = 220, -- scrollable menu
    get = function() return MyDB.profile end,
    set = function(value) MyDB.profile = value end,
    prefix = "MyAddon_",
})
```

