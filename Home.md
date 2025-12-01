# LibEQOL Docs

Quality-of-life library for WoW. Current module: `LibEQOLEditMode` helper (selection overlays, dialogs, widgets). Planned: `LibEQOLSettingsMode` using the same core stack. The umbrella loader (`LibEQOL.lua`) surfaces sublibs on `_G.LibEQOL`.

- [API](api)
- [Getting started](getting-started)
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

Tips: load `LibStub` before the library when embedding; Edit Mode is blocked in combat.
