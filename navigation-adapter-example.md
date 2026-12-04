# Navigation adapter example

This runnable example uses LibEQOL 26 Beta 1 or newer. It adds two category buttons and a search box to the Edit Mode settings dialog. It renders existing settings through LibEQOL's row renderer.

[Download navigation-adapter-example.lua](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/navigation-adapter-example.lua)
The [full navigation example](navigation-full-example) includes Blizzard-style tabs, optional search and simulator screenshots.

## Run the example

1. Save the Lua file in a test addon that loads LibEQOL Edit Mode, and add it to the addon's TOC or XML after the library. It supports the addon's private embed and the public LibStub entry point. The factory applies to the whole library instance, so use a private embed when testing alongside other addons that use navigation.
2. Reload the UI, exit Blizzard Edit Mode if it is open, and run `/leqolnavdemo`.
3. Switch between **Appearance** and **Text**. Type `outline` while Appearance is selected to find **Outline text** in the Text category. Try `appearance glow` to match both the category and setting label. Clearing the search returns to the selected category. Toggle a checkbox and switch away and back to verify that its value is retained until reload.

## Use it in your addon

Copy the adapter factory (`makeAdapter`) and its registration into your own module, such as `Helpers/LEMNavigation.lua`. The demo section below the registration is only needed for `/leqolnavdemo`. Load the module after LibEQOL and before the code that opts frames in.

Keep your current settings and callbacks. In this example, `navigation.categories` is an ordered list of `{ name, groups }` tables. Match each group in `groups` to a settings row's `parentId` (the `id` of its collapsible group). This small adapter displays the rows assigned to those groups and searches their labels and category names.

For an already registered Edit Mode frame:

```lua
EditMode:AddFrameSettings(frame, existingSettings)
EditMode:SetFrameSettingsNavigation(frame, navigation)
```

For the standalone dialog:

```lua
EditMode:ShowStandaloneSettingsDialog(frame, {
    settings = existingSettings,
    settingsNavigation = navigation,
})
```

The example renders settings rows only. If your dialog needs registered action or reset buttons, render the entries returned by `dialog:GetNavigationButtons()` in your adapter. See [Settings navigation](api#settings-navigation) for the factory contract, group focus, and context handling.
