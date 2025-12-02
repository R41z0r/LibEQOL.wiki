# LibEQOL Docs

LibEQOL ships two helper modules:
- **LibEQOLEditMode-1.0** – selection overlays, dialog widgets, and helpers for the Edit Mode settings frame.
- **LibEQOLSettingsMode-1.0** – helpers for the Blizzard Settings UI (categories, controls, sound dropdown, multi-select, color overrides).

The umbrella loader (`LibEQOL.lua`) surfaces sublibs on `_G.LibEQOL`. Load `LibStub` before the library when embedding.

## Edit Mode
- [Getting started](getting-started)
- [API](api)
- Widgets
  - [Checkbox](widgets/checkbox.md)
  - [Checkbox + Color](widgets/checkbox-color.md)
  - [Collapsible](widgets/collapsible.md)
  - [Color](widgets/color.md)
  - [Divider](widgets/divider.md)
  - [Dropdown](widgets/dropdown.md)
  - [Dropdown + Color](widgets/dropdown-color.md)
  - [Multi Dropdown](widgets/multi-dropdown.md)
  - [Slider](widgets/slider.md)
- Examples
  - [EditModeExamples.lua](https://github.com/R41z0r/LibEQOLWiki/wiki/EditModeExamples.lua)
  - [Overlay toggle + drag predicate + collapse-exclusive](overlay-toggle-example.lua)

## Settings Mode
- [Overview](settings/overview.md)
- [Getting started](settings/getting-started.md)
- [Controls](settings/controls.md)
- Widgets
  - [Multi Dropdown](settings/multi-dropdown.md)
  - [Sound Dropdown](settings/sound-dropdown.md)
  - [Color Overrides](settings/color-overrides.md)
- [Examples](settings/examples.md)
