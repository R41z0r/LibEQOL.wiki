# LibEQOL Docs

LibEQOL ships two helper modules:
- **LibEQOLEditMode-1.0** – selection overlays, dialog widgets, and helpers for the Edit Mode settings frame.
- **LibEQOLSettingsMode-1.0** – helpers for the Blizzard Settings UI (categories, controls, sound dropdown, multi-select, color overrides).

The umbrella loader (`LibEQOL.lua`) surfaces sublibs on `_G.LibEQOL`. Load `LibStub` before the library when embedding.

## Edit Mode
- [Getting started](getting-started)
- [API](api)
- Widgets
  - [Checkbox](checkbox)
  - [Checkbox + Color](checkbox-color)
  - [Collapsible](collapsible)
  - [Color](color)
  - [Divider](divider)
  - [Dropdown](dropdown)
  - [Dropdown + Color](dropdown-color)
  - [Multi Dropdown](multi-dropdown)
  - [Slider](slider)
- Examples
  - [EditModeExamples.lua](https://github.com/R41z0r/LibEQOLWiki/wiki/EditModeExamples.lua)
  - [Overlay toggle + drag predicate + collapse-exclusive](overlay-toggle-example.lua)

## Settings Mode
- [Overview](settings-overview)
- [Getting started](settings-getting-started)
- [Controls](settings-controls)
- Widgets
  - [Checkbox](settings-checkbox)
  - [Dropdown](settings-dropdown)
  - [Slider](settings-slider)
  - [Multi Dropdown](settings-multi-dropdown)
  - [Sound Dropdown](settings-sound-dropdown)
  - [Color Overrides](settings-color-overrides)
  - [Button / Text / Header](settings-button)
  - [Keybind](settings-keybind)
- [Examples](settings-examples)
