# Edit Mode navigation with tabs and search

This is the full navigation example adapted from EnhanceQoL and the Sensei test. It uses LibEQOL's settings-row renderer and Blizzard's `PanelTopTabButtonTemplate`. The addon supplies its settings, group IDs and navigation options.

- [Download LEMNavigation.lua](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/LEMNavigation.lua)
- [Download navigation-full-demo.lua](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/navigation-full-demo.lua)

## What it can show

Screenshots captured in the WoW Forever UI simulator with LibEQOL `26-beta1` and the demo settings.

### Categories

Each category groups existing settings sections. The category list shows which tabs each category contains.

![Category list showing Bar, Text and Visibility](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/navigation/categories.png)

### Tabs

The category opens to a tab strip. Each tab renders its own controls and can reset its own settings.

![Bar category with General, Border and Highlight tabs](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/navigation/tabs.png)

### Search and highlight

Search spans the categories. Selecting a result opens its tab, scrolls the setting into view and highlights the row. Back returns to the results.

![Search results for font size with the category and tab path](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/navigation/search.png)

![Font size control highlighted in the Text category](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/navigation/highlight.png)

### Tabs without search

Put all groups you want to show in one category to open directly to tabs. Set `showSearch = false` to hide the search box.

![Direct view with General, Border and Highlight tabs and no search box](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/navigation/tabs-only.png)

## Run the demo

Use LibEQOL `26-beta1` or later. Load the private embed, the adapter and the demo in that order. For example, with the private XML in a `LibEQOL` directory:

```text
LibEQOL/LibEQOLEditModePrivate.xml
LEMNavigation.lua
navigation-full-demo.lua
```

Outside Blizzard Edit Mode, run `/leqolnavfull` for categories and search, or `/leqolnavfull tabs` for tabs without search.

## Use it in your addon

Load `LEMNavigation.lua` after the library. Call the installer once on your library instance, then opt in each frame. A private embed keeps the adapter factory scoped to your addon. With LibStub, the installed factory belongs to the shared instance.

```lua
local _, addon = ...
local EditMode = addon.LibEQOLEditMode

addon.InstallLEMQOLNavigation(EditMode)

local navigation = {
    categories = {
        { id = "bar", name = "Bar", groups = { "general", "border", "highlight" } },
    },
    showSearch = false,
    hideCategoryTitle = true,
}

-- Use your already registered frame and the existing settings table.
EditMode:AddFrameSettings(frame, existingSettings)
EditMode:SetFrameSettingsNavigation(frame, navigation)
```

In this example, `general`, `border`, and `highlight` are the IDs of your existing `SettingType.Collapsible` groups. Each control's `parentId` points to its group. For the same view in a standalone dialog, pass the table as `settingsNavigation` to `ShowStandaloneSettingsDialog`.

The [small adapter example](navigation-adapter-example) shows the factory contract with less code. See [Settings navigation](api#settings-navigation) for the API details.
