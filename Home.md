# LibEQOL Docs

LibEQOL ships two helper modules:
- **LibEQOLEditMode-1.0** – selection overlays, dialog widgets, and helpers for the Edit Mode settings frame.
- **LibEQOLSettingsMode-1.0** – helpers for the Blizzard Settings UI (categories, controls, sound dropdown, multi-select, color overrides).

The public umbrella loader (`LibEQOL.lua`) exposes the sublibs on `_G.LibEQOL` and uses LibStub. The Edit Mode helper also supports a [private embed](getting-started#private-edit-mode-embed) without LibStub.
Download: [CurseForge](https://www.curseforge.com/wow/addons/libeqol)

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
  - [Button / Text / Header](settings-button)
  - [Checkbox](settings-checkbox)
  - [Color Overrides](settings-color-overrides)
  - [Dropdown](settings-dropdown)
  - [Keybind](settings-keybind)
  - [Multi Dropdown](settings-multi-dropdown)
  - [Slider](settings-slider)
  - [Sound Dropdown](settings-sound-dropdown)
- [Examples](settings-examples)
