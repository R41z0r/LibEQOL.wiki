# Sortable List (Settings)

Available in LibEQOL 24 and later. This Settings Mode control manages an ordered list on WoW Retail and WoW Forever. The row shows each entry with up/down controls, drag-and-drop reordering with a highlighted drop target, a floating text preview while dragging, an optional delete button, and an optional Add button that can either use simple options or a caller-provided menu generator.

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

## SavedVariables Example
```lua
addon.db.testData = addon.db.testData or {
    { value = "class", label = "Class Colors" },
    { value = "reaction2", label = "Reaction 2" },
    { value = "reaction", label = "Reaction" },
}

SettingsLib:CreateSortableList(addon.SettingsLayout.rootCategory, {
    key = "TestDataOrder",
    name = "Colors",
    getItems = function()
        addon.db.testData = addon.db.testData or {}
        return addon.db.testData
    end,
    setItems = function(items)
        addon.db.testData = items
    end,
    addOptions = {
        { value = "class", label = "Class Colors" },
        { value = "reaction", label = "Reaction" },
        { value = "reaction2", label = "Reaction 2" },
        { value = "reaction3", label = "Reaction 3" },
    },
    draggable = true,
    dragGhost = true,
    dropHighlightColor = { 0.2, 0.7, 0.2, 0.28 },
})
```

## Data
- `items` – array of strings/numbers or entry tables.
- `getItems()` / `setItems(items, action, item, oldIndex, newIndex)` – dynamic backing store. Use these instead of `items` for SavedVariables.
- `get()` / `set(items, action, item, oldIndex, newIndex)` – aliases for `getItems` / `setItems`.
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

Dynamic Add menu:
```lua
SettingsLib:CreateSortableList(category, {
    name = "Priority",
    getItems = function() return MyDB.priority end,
    setItems = function(items) MyDB.priority = items end,
    addOptionFunc = function(currentItems, list)
        return MyAddon_BuildAvailablePriorityEntries(currentItems)
    end,
})
```

Caller-built menu:
```lua
SettingsLib:CreateSortableList(category, {
    name = "Priority",
    getItems = function() return MyDB.priority end,
    setItems = function(items) MyDB.priority = items end,
    menuGenerator = function(owner, rootDescription, list, currentItems)
        list:AddMenuOption({ value = "focus", label = "Focus" })
        list:AddMenuOption({ value = "targettarget" }, "Target of Target")
    end,
})
```

Custom Add handling:
```lua
SettingsLib:CreateSortableList(category, {
    name = "Priority",
    getItems = function() return MyDB.priority end,
    setItems = function(items) MyDB.priority = items end,
    onAddButtonClick = function(list, currentItems)
        list:AddItem({ value = "focus", label = "Focus" })
    end,
})
```

`addValues` is an alias for `addOptions`. A single simple Add option is inserted directly. `AddMenuOption(option, text?)` is available only while `menuGenerator` is building the menu. Both menu callbacks receive a shallow copy of the current list. Use the pooled row synchronously. For a deferred picker, write to your backing store and let Settings rebuild the control.

## Drag and Drop
Dragging is enabled by default. While dragging, the source row fades, valid target rows show a translucent highlight, and a small floating preview follows the mouse with the row text.

```lua
SettingsLib:CreateSortableList(category, {
    name = "Colors",
    getItems = function() return MyDB.colorOrder end,
    setItems = function(items) MyDB.colorOrder = items end,
    dropHighlightColor = { 0.2, 0.7, 0.2, 0.28 },
    dragGhostWidth = 170,
    dragGhostColor = { 0.04, 0.05, 0.06, 0.9 },
    dragGhostTextColor = { 1, 1, 1, 1 },
})
```

Disable drag or just the floating preview:
```lua
SettingsLib:CreateSortableList(category, {
    name = "Colors",
    getItems = function() return MyDB.colorOrder end,
    setItems = function(items) MyDB.colorOrder = items end,
    drag = false,      -- or draggable = false
    dragGhost = false, -- or showDragGhost = false
})
```

## Callbacks
- `onChanged(items, action, item, oldIndex, newIndex)` / `callback(...)` – called after move, delete, or add.
- `onReorder(items, item, oldIndex, newIndex)` – called after up/down or drag reordering.
- `onDelete(item, oldIndex, items)` – called after deletion.
- `onAdd(item, newIndex, items)` – called after Add.
- `setItems(items, action, item, oldIndex, newIndex)` should persist the full list. `items` is copied before callbacks are fired.

## Options
- `drag = false` or `draggable = false` – disables drag-and-drop reordering. Dragging is enabled by default.
- `dropHighlightColor = { r, g, b, a }` – customizes the drop target highlight. `highlightColor` is an alias.
- `dragGhost = false` or `showDragGhost = false` – disables the floating text preview while dragging.
- `dragGhostWidth`, `dragGhostHeight`, `dragGhostOffsetX`, `dragGhostOffsetY`, `dragGhostColor`, `dragGhostTextColor` – customize the floating drag preview.
- `delete = false` or `deletable = false` (also `onDelete = false`) – hides the delete button.
- `add = false` – hides the Add button.
- `addButtonText` / `addText`, `addButtonWidth`, `emptyAddText`.
- `rowHeight`, `spacing`, `height`, `minHeight`, `padding`, `buttonSize`.
- `upTooltip`, `downTooltip`, `deleteTooltip`.
- `onReorder(items, item, oldIndex, newIndex)`, `onDelete(item, oldIndex, items)`, `onAdd(item, newIndex, items)`, `onChanged(items, action, item, oldIndex, newIndex)`.
- `parent`, `parentCheck`, `isEnabled`, `parentSection`/`expandWith`, `searchtags`, and `notify`.

## Notes
- Duplicate prevention uses each entry's identity (`value`, `key`, `id`, `text`, `label`, or `name`). Set `allowDuplicates = true` if the same identity can appear multiple times.
- `notify = true` uses `key`/`name`/`text` as the notify tag; a string can be passed for an explicit tag.
- After move, add, or delete, the control asks the Settings layout to repair itself so the surrounding scroll region can resize.
