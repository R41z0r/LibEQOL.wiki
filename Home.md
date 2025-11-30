# LibEQOL Docs

Quality-of-life library for WoW. Current module: `LibEQOLEditMode` helper (selection overlays, dialogs, widgets). Planned: `LibEQOLSettingsMode` using the same core stack. The umbrella loader (`LibEQOL.lua`) surfaces sublibs on `_G.LibEQOL`.

- [Getting started](getting-started.md)
- [API](api.md)
- Widgets
  - [Checkbox](widgets/checkbox.md)
  - [Dropdown](widgets/dropdown.md)
  - [Multi Dropdown](widgets/multi-dropdown.md)
  - [Slider](widgets/slider.md)
  - [Color](widgets/color.md)
  - [Checkbox + Color](widgets/checkbox-color.md)
  - [Dropdown + Color](widgets/dropdown-color.md)
  - [Divider](widgets/divider.md)
  - [Collapsible](widgets/collapsible.md)

Tips: load `LibStub` before the library when embedding; Edit Mode is blocked in combat.
