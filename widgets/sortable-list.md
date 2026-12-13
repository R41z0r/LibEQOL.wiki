# Sortable List

Use `EditMode.SettingType.SortableList` to let players reorder a fixed set of items. Drag anywhere on a row with the left mouse button. A translucent copy follows the cursor from the point you grabbed. Drop in the middle of another row to swap the two highlighted entries. Drop near the top or bottom edge to insert at the green line. Release outside the list to cancel.

For the Blizzard Settings panel, see [Settings Mode sortable list](settings-sortable-list).

## Add a list to a frame

Start with `EditMode` and a registered `MyFrame` from [Getting started](getting-started#first-frame). This example stores one order for the session and shows the resulting category names on the frame. If the frame already has settings, insert the two descriptors into its existing settings array. A second call to `AddFrameSettings` replaces that array.

```lua
local items = {
    { key = "quests", label = "Quests" },
    { key = "achievements", label = "Achievements" },
    { key = "professions", label = "Professions" },
}
local defaults, labels = {}, {}
for i, item in ipairs(items) do
    defaults[i] = item.key
    labels[item.key] = item.label
end

local order = CopyTable(defaults)
local preview = MyFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
preview:SetPoint("CENTER")
local function refresh()
    local lines = {}
    for i, key in ipairs(order) do
        lines[i] = labels[key]
    end
    preview:SetText(table.concat(lines, "\n"))
end
refresh()

EditMode:AddFrameSettings(MyFrame, {
    { kind = EditMode.SettingType.Divider, name = "Category order" },
    {
        kind = EditMode.SettingType.SortableList,
        name = "Categories",
        tooltip = "Drag entries to reorder",
        items = items,
        default = defaults,
        get = function(layoutName, layoutIndex)
            return order
        end,
        set = function(layoutName, keys, layoutIndex)
            order = CopyTable(keys)
            refresh()
        end,
    },
})
```

## Save and restore the order

- Give each item a stable, unique `key` and a localized `label`. Store keys so changing the client language keeps the same order.
- Return a dense array of keys from `get`, with each item present once. When loading an older profile, skip unknown or duplicate keys and append missing items in default order.
- A completed move calls `set` once with a fresh array. The list reads `get` again immediately. Store the new order before returning and refresh the affected UI. Dropping on the original row or cancelling leaves the saved order untouched.
- For persistence, read and write the same SavedVariables profile in both callbacks. Use the layout arguments if each layout has its own order. Reset can pass the actual `default` array to `set`, so copy it before modifying or saving it.

Use a [divider](divider) for a visible heading. The list uses the full row width. Optional `isEnabled(layoutName, layoutIndex)` and `isShown(layoutName, layoutIndex)` callbacks control interaction and visibility.
