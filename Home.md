# LibEQOL Docs

Quality-of-life library for WoW. Current module: `LibEQOLEditMode` helper (selection overlays, dialogs, widgets). Planned: `LibEQOLSettingsMode` using the same core stack. The umbrella loader (`LibEQOL.lua`) surfaces sublibs on `_G.LibEQOL`.

- [Getting started](getting-started)
- [API](api)
- Widgets
  - [Checkbox](widgets/checkbox)
  - [Dropdown](widgets/dropdown)
  - [Multi Dropdown](widgets/multi-dropdown)
  - [Slider](widgets/slider)
  - [Color](widgets/color)
  - [Checkbox + Color](widgets/checkbox-color)
  - [Dropdown + Color](widgets/dropdown-color)
  - [Divider](widgets/divider)
  - [Collapsible](widgets/collapsible)

Tips: load `LibStub` before the library when embedding; Edit Mode is blocked in combat.
