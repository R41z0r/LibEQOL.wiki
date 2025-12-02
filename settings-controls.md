# Controls

API surface for `LibEQOLSettingsMode-1.0`. All controls accept `parent`/`parentCheck` to gate visibility/enabling and `searchtags` to improve Settings search.

## Categories
- `CreateRootCategory(name, sort?)` – registers the top-level AddOn category. Defaults to alphabetical sort.
- `CreateCategory(parentCategory, name, sort?)` – registers a subcategory under `parentCategory` (or the root if omitted).
- `SetVariablePrefix(prefix)` – prefix used when proxy settings are registered (defaults to `LibEQOLSettings_...`).
- `SetNewTagResolver(function(idOrVar) -> bool)` – decide whether to show the “New” badge on categories/controls.

## Core controls
- `CreateCheckbox(cat, { key, name, default, get, set, desc?, searchtags? })`
- `CreateSlider(cat, { key, name, default, min, max, step, formatter?, get, set, desc?, searchtags? })`
- `CreateDropdown(cat, { key, name, default, values|optionfunc, varType?, get, set, desc?, searchtags? })`
- `CreateMultiDropdown(cat, { key, name, values|optionfunc, isSelected?, setSelected?, getSelection|get?, setSelection|set?, summary?, hideSummary?, searchtags? })` – see [Settings Multi Dropdown](settings-multi-dropdown).
- `CreateSoundDropdown(cat, { key, name, values|options|optionfunc, get, set, callback?, soundResolver?, previewSoundFunc?, playbackChannel?, getPlaybackChannel?, placeholderText?, previewTooltip?, menuHeight?, frameWidth?, frameHeight?, parentCheck? })` – see [Settings Sound Dropdown](settings-sound-dropdown).
- `CreateColorOverrides(cat, { entries, getColor, setColor, getDefaultColor?, parentCheck? })` – renders a list of swatches with reset/default support (see [Settings Color Overrides](settings-color-overrides)).

## Utility controls
- `CreateHeader(cat, text)`
- `CreateText(cat, text)` – hint line with small text styling.
- `CreateButton(cat, { text, func|click, desc?, searchtags? })` – uses the Settings button template.
- `CreateKeybind(cat, { bindingIndex, key?, name?, desc?, searchtags? })`

Notes:
- `values` tables can be arrays (`{ { text = "...", value = "Key" }, ... }`) or key/value maps (`{ VALUE = "Label", ... }`); plain strings/numbers are accepted.
- `optionfunc` may return the values table dynamically.
- `varType` defaults based on the `default` type (number/boolean/string).
- For sliders, `formatter(value)` can return text for the right-hand label.
- Multi dropdown and sound dropdown have dedicated pages under Settings Mode → Widgets.
