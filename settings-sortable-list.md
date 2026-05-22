# Sortable List (Settings)

Custom Settings row for ordered lists. The row shows each entry with up/down controls, an optional delete button, and an optional Add button that can either use simple options or a caller-provided menu generator.

```lua
SettingsLib:CreateSortableList(category, {
    key = "ColorOrder",
    name = "Colors",
    getItems = function()
        return MyDB.colorOrder
    end,
    setItems = function(items)
        MyDB.colorOrder = items
    end,
    addOptions = {
        { value = "class", label = "Class Colors" },
        { value = "reaction", label = "Reaction" },
    },
    onChanged = function(items, action, item, oldIndex, newIndex)
        -- action is "move", "delete", or "add"
    end,
})
```

`getItems` must return the current persisted order. If it always returns a new empty table, the list will appear empty again when Blizzard rebuilds pooled Settings rows during scrolling.

## Data
- `items` – array of strings/numbers or entry tables.
- `getItems()` / `setItems(items, action, item, oldIndex, newIndex)` – dynamic backing store. Use these instead of `items` for SavedVariables.
- Entry tables may use `value`, `key`, or `id` for identity and `label`, `text`, or `name` for display.
- `allowDuplicates = true` – lets Add insert entries with the same identity.

## Add Menu
Simple Add menu:
```lua
SettingsLib:CreateSortableList(category, {
    name = "Priority",
    getItems = function() return MyDB.priority end,
    setItems = function(items) MyDB.priority = items end,
    addOptions = {
        { value = "focus", label = "Focus" },
        { value = "targettarget", label = "Target of Target" },
    },
})
```

Caller-built menu:
```lua
SettingsLib:CreateSortableList(category, {
    name = "Priority",
    getItems = function() return MyDB.priority end,
    setItems = function(items) MyDB.priority = items end,
    menuGenerator = function(owner, rootDescription, list)
        list:AddMenuOption({ value = "focus", label = "Focus" })
        list:AddMenuOption({ value = "targettarget", label = "Target of Target" })
    end,
})
```

## Options
- `drag = false` or `draggable = false` – disables drag-and-drop reordering. Dragging is enabled by default.
- `dropHighlightColor = { r, g, b, a }` – customizes the drop target highlight.
- `dragGhost = false` or `showDragGhost = false` – disables the floating text preview while dragging.
- `dragGhostWidth`, `dragGhostHeight`, `dragGhostOffsetX`, `dragGhostOffsetY`, `dragGhostColor`, `dragGhostTextColor` – customize the floating drag preview.
- `delete = false` or `deletable = false` – hides the delete button.
- `add = false` – hides the Add button.
- `addButtonText` / `addText`, `addButtonWidth`, `emptyAddText`.
- `rowHeight`, `spacing`, `height`, `minHeight`, `buttonSize`.
- `onReorder(items, item, oldIndex, newIndex)`, `onDelete(item, oldIndex, items)`, `onAdd(item, newIndex, items)`, `onChanged(items, action, item, oldIndex, newIndex)`.
- `parent`, `parentCheck`, `isEnabled`, `parentSection`/`expandWith`, `searchtags`, and `notify`.
