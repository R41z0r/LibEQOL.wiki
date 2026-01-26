# Settings Input

Plain text or numeric input control for Blizzard Settings.

```lua
SettingsLib:CreateInput(cat, {
    key = "ExportString",
    name = "Export string",
    default = "",
    get = function() return MyDB.exportString end,
    set = function(value) MyDB.exportString = value end,
    readOnly = true,
    selectAllOnFocus = true,
    multiline = true,          -- optional
    multilineHeight = 80,      -- optional
    prefix = "MyAddon_",
})
```

Options:
- `numeric = true` – parses numbers on commit.
- `maxChars` – max input length.
- `inputWidth` – fixed width (single- or multiline; clamped to 170 or available space).
- `multiline = true` – use scrollable multi-line input (Settings only).
- `multilineHeight` / `height` – height for multiline input.
- `formatter(value)` – format display text.
- `readOnly = true` – lock edits but keep text selectable.
- `selectAllOnFocus = true` – highlight text on focus.
- `placeholder` – instruction text for multiline input.
- `justifyH` – set input text justification (`"LEFT"`, `"CENTER"`, `"RIGHT"`).
