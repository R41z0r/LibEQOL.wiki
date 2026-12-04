# Dropdown

Single-select dropdown (radio buttons or custom generator). For multi-select menus with a summary line, use [Multi Dropdown](multi-dropdown).

Required fields:
- `name`
- `kind = EditMode.SettingType.Dropdown`
- `default` (value)
- `get(layoutName, layoutIndex)` → value
- `set(layoutName, value, layoutIndex)`

Options:
- `values = { { text = "Option", value = "storedValue" }, ... }` creates radio rows. Use `text` or `label` for the label. When `value` is omitted, the label is the stored value.
- `values(layoutName, layoutIndex)` can return the option list when the menu is generated.
- `generator(owner, rootDescription, data)` for fully custom menus
- `height` to force a scrollable menu
- `useOldStyle = true` to use the classic `WowStyle1DropdownTemplate` instead of the modern Settings dropdown
- `isEnabled(layoutName)` or `disabled(layoutName)`
- `isShown(layoutName)` or `hidden(layoutName)` to hide the row entirely (layout resizes)
- `tooltip = "..."` to show a GameTooltip on hover


Example (radio list):
```lua
{
    name = "Direction",
    kind = EditMode.SettingType.Dropdown,
    default = "UP",
    values = {
        { text = "Up", value = "UP" },
        { text = "Down", value = "DOWN" },
        { text = "Left", value = "LEFT" },
        { text = "Right", value = "RIGHT" },
    },
    get = function(layout) return MyDB[layout].direction end,
    set = function(layout, value) MyDB[layout].direction = value end,
}
```

Example GIF:
![Dropdown example](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOLWiki/assets/widgets/dropdown/example.gif)

## Sound Dropdown

Use `kind = EditMode.SettingType.SoundDropdown` with the same fields as a standard Edit Mode dropdown. Each option supplied through `values` gets a speaker button when its resolved value is present and nonempty. Clicking the speaker plays a preview and keeps the selected value unchanged.

The preview accepts a numeric sound kit ID (including a numeric string) for `PlaySound`, or a sound file path for `PlaySoundFile`. `playbackChannel` defaults to `"Master"`.

- `previewSoundFunc(value, option, data)` can handle playback. If the callback returns normally, it handles the preview regardless of its return value. If it raises an error, the widget tries built-in playback.
- `soundResolver(value, option, data)` can map the option value to a sound kit ID or file path before built-in playback. Return `nil` to let the widget continue resolving the value.
- When the public Edit Mode library has access to `LibSharedMedia-3.0` through `LibStub`, it tries to resolve a string value as a registered sound name after the custom resolver. The private library can use a `soundResolver` for named sounds. If lookup yields no sound, playback uses the original value.

```lua
{
    name = "Alert sound",
    kind = EditMode.SettingType.SoundDropdown,
    default = SOUNDKIT.READY_CHECK,
    values = {
        { text = "Ready check", value = SOUNDKIT.READY_CHECK },
        { text = "Chime", value = [[Interface\AddOns\MyAddon\Media\Chime.ogg]] },
    },
    get = function(layout) return MyDB[layout].alertSound end,
    set = function(layout, value) MyDB[layout].alertSound = value end,
}
```

A custom menu receives the helper as the fourth argument of `generator(owner, rootDescription, data, attachPreview)`. Pass the description returned by a standard labeled row such as `CreateRadio` or `CreateButton` to `attachPreview(description, value, label)`. You can also call `attachPreview(description, { value = value, text = label })`. The row needs a label font string and Blizzard's menu attachment support to display the speaker. Only rows you pass to `attachPreview` get the button.
