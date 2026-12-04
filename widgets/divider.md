# Divider

A visual separator between setting rows. Use `kind = EditMode.SettingType.Divider`.

- `label` adds a centered heading with gold lines on either side. Omit it or use an empty string for the plain Blizzard divider.
- `name` is optional metadata. Navigation adapters can use it in search paths.
- `isShown(layoutName)` or `hidden(layoutName)` controls whether the divider occupies space.
- Use `parentId` to place the divider in an existing collapsible group or tab.

The labeled divider is available in LibEQOL `26-beta3` and later. Dividers have no value callbacks or stored value.

```lua
{
    kind = EditMode.SettingType.Divider,
    name = "Border",
    label = "Border",
    parentId = "appearance",
}
```

Plain divider:
![Plain divider example](https://raw.githubusercontent.com/wiki/R41z0r/LibEQOL/assets/widgets/divider/example.png)
