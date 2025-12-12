# Checkbox + Slider (Settings)

Single-row control with a checkbox and a dependent slider, using Blizzard’s `SettingsCheckboxSliderControlTemplate`.

Required:
- `key` – checkbox setting key.
- `sliderKey` – slider setting key.
- `prefix` **or** `variable` for each setting (or `sliderPrefix`/`sliderVariable` for the slider). Global `SetVariablePrefix` still works but is deprecated.
- Slider bounds: `sliderMin|min`, `sliderMax|max`. `sliderStep|step` optional (default 1).
- Slider `sliderGet|get` and `sliderSet|set` (number).

Checkbox fields:
- `name`/`text`/`cbLabel` for the checkbox label (also row label).
- `default`, `get`, `set`.
- `desc`/`tooltip` for the checkbox tooltip.

Slider fields:
- `sliderName`/`sliderLabel`.
- `sliderDefault` (defaults to `sliderMin` or 0).
- `sliderFormatter` (or `formatter`) to format the right-hand value label.
- `sliderDesc`/`sliderTooltip` for the slider tooltip.

Shared options:
- `searchtags`.
- `parent` / `parentCheck` to gate visibility/enabling off another initializer or predicate.
- `isEnabled` (bool/function) for an extra enable rule (ignored when `parentCheck` is present).
- `parentSection`/`expandWith` to inherit visibility from an expandable section.
- `notify` (checkbox) and `sliderNotify` (slider) to call `Settings.NotifyUpdate(...)` on change. Tags are auto-prefixed with your current prefix.

Example:
```lua
SettingsLib:CreateCheckboxSlider(cat, {
    -- Checkbox
    key = "UseOpacity",
    name = "Use custom opacity",
    default = true,
    get = function() return MyDB.useOpacity end,
    set = function(v) MyDB.useOpacity = v end,
    prefix = "MyAddon_",

    -- Slider
    sliderKey = "Opacity",
    sliderName = "Opacity",
    sliderMin = 0.1,
    sliderMax = 1,
    sliderStep = 0.05,
    sliderDefault = 0.8,
    sliderGet = function() return MyDB.opacity end,
    sliderSet = function(v) MyDB.opacity = v end,
    sliderFormatter = function(v) return string.format("%d%%", v * 100) end,
})
```
