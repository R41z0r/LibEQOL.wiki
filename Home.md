# LibEQOL Docs

LibEQOL ships four helper modules:
- **LibEQOLEditMode-1.0** – selection overlays, dialog widgets, and helpers for the Edit Mode settings frame.
- **LibEQOLNativeEditMode-1.0** – optional native edit-mode manager flow (separate include).
- **LibEQOLSettingsMode-1.0** – helpers for the Blizzard Settings UI (categories, controls, sound dropdown, multi-select, color overrides).
- **LibEQOLDebugMode-1.0** – explicit opt-in debug sessions with timeline capture and bug report export.

The umbrella loader (`LibEQOL.lua`) surfaces sublibs on `_G.LibEQOL`. Load `LibStub` before the library when embedding.
Download: [CurseForge](https://www.curseforge.com/wow/addons/libeqol)

## Install / embed
- Standalone: drop `LibEQOL` into `Interface/AddOns` and enable it (loads automatically).
- Embedded: place it under `libs/` and include `LibEQOL.xml` before calling the API.
- Optional modules:
  - Native Edit Mode: include `LibEQOLNativeEditMode.xml`.
  - Debug Mode: include `LibEQOLDebugMode.xml`.
- Packaging/CI: **Do not list LibEQOL as a BigWigs packager External** (it can bleed into other addons and cause XML/template conflicts). Vendor it into your repo instead; the GitHub Action in this repo downloads the latest release ZIP, extracts it to `destination/LibEQOL`, and stages it for commit:
  ```yaml
  - name: Install LibEQOL
    uses: R41z0r/LibEQOL@v1.0.0
    with:
      destination: EnhanceQoL/libs   # results in EnhanceQoL/libs/LibEQOL
  ```

## Edit Mode
- [Getting started](getting-started)
- [API](api)
- [Standalone settings dialog](standalone-settings-dialog)
- [Manager toggles](api#edit-mode-manager-toggle-panel)
- Widgets
  - [Checkbox](checkbox)
  - [Checkbox + Color](checkbox-color)
  - [Collapsible](collapsible)
  - [Color](color)
  - [Divider](divider)
  - [Dropdown](dropdown)
  - [Dropdown + Color](dropdown-color)
  - [Input](input)
  - [Multi Dropdown](multi-dropdown)
  - [Slider](slider)
- Examples
  - [EditModeExamples.lua](https://github.com/R41z0r/LibEQOL/wiki/EditModeExamples.lua)
  - [Overlay toggle + drag predicate + collapse-exclusive](overlay-toggle-example.lua)

## Settings Mode
- [Overview](settings-overview)
- [Getting started](settings-getting-started)
- [Controls](settings-controls)
- Widgets
  - [Button / Text / Header](settings-button)
  - [Checkbox](settings-checkbox)
  - [Checkbox + Button](settings-checkbox-button)
  - [Checkbox + Dropdown](settings-checkbox-dropdown)
  - [Checkbox + Slider](settings-checkbox-slider)
  - [Color Overrides](settings-color-overrides)
  - [Dropdown](settings-dropdown)
  - [Input](settings-input)
  - [Keybind](settings-keybind)
  - [Multi Dropdown](settings-multi-dropdown)
  - [Scroll Dropdown](settings-scroll-dropdown)
  - [Slider](settings-slider)
  - [Sound Dropdown](settings-sound-dropdown)
- [Examples](settings-examples)

## Debug Mode
- [Overview](debug-overview)
- [Getting started](debug-getting-started)
- [API](debug-api)
- [Examples](https://raw.githubusercontent.com/R41z0r/LibEQOL/main/examples/DebugModeExamples.lua)
