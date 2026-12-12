# Cross-addon Edit Mode

These features are in development after release 26. They apply to compatible versions of `LibEQOLEditMode` in Blizzard Edit Mode. The optional `LibEQOLNativeEditMode` manager has its own controls. Older copies only participate in the features they support.

## What players see

| Action | Result |
| --- | --- |
| Drag with Snap enabled | Eligible Blizzard frames and visible frames from participating addons can act as snap targets. The dropped frame keeps its own position. Moving the target later leaves it in place. |
| Click where frames overlap | The chooser lists the clicked frame first. Pick a frame to open its own settings and close the previous Edit Mode dialog. Anchor mode limits the choices to the active instance. |
| Click the manager eye | Toggle selection overlays across participating addons. The optional eye in a frame's settings affects just that frame. |
| Open the visibility menu | Browse registered rows by addon and category. Hover over a row to highlight its visible overlays. The panel blocks tooltips from frames behind it. |
| Type in the search box | Match part of a frame label, category or addon name, ignoring case. **Show all** and **Hide all** apply only to enabled matches across all groups. Press Esc or close the menu to clear the filter. |

## Choose one entry point

Use the [installation instructions](getting-started) for your addon. Put one of these lookups at the top of the file that registers your frames.

**Public LibStub embed** after loading LibStub and `LibEQOL.xml`

```lua
local addonName, addon = ...
local EditMode = LibStub("LibEQOLEditMode-1.0")
```

**Private embed** after loading `LibEQOLEditModePrivate.xml`

```lua
local addonName, addon = ...
local EditMode = addon.LibEQOLEditMode
```

The public lookup shares one registry across callers. Prefix toggle and category IDs with your addon name. Private copies keep separate registries and can reuse IDs. In either case, `addonName` controls grouping. It does not make an ID unique.

## Register a frame and a menu row

Use the same instance for both calls. The example creates a small label and keeps its last position in memory. To restore positions after a reload, save the offsets by layout in your addon's SavedVariables and apply them when the layout changes.

```lua
local frame = CreateFrame("Frame", nil, UIParent)
frame:SetSize(180, 44)
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 100)
frame.editModeName = addonName .. " - Status"
local label = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
label:SetPoint("CENTER")
label:SetText(frame.editModeName)

EditMode:AddFrame(frame, function(_, layoutName, point, x, y)
    addon.lastPosition = { layout = layoutName, point = point, x = x, y = y }
end, { point = "CENTER", x = 0, y = 100, enableOverlayToggle = true })

EditMode:AddManagerToggle({
    id = addonName .. ":status",
    addonName = addonName,
    category = { id = addonName .. ":general", label = "General" },
    label = "Status",
    frame = frame,
})
```

`AddFrame` enables selection, the shared eye, overlap handling and eligible snap targets. `enableOverlayToggle` adds the per-frame eye. The visibility row is optional. Its default action calls `SetShown` on the supplied frame. If your addon already manages visibility, provide `get` and `set` callbacks and keep `frame` or `frames` for hover highlighting.

## Configure the panel once

One library instance can display a plain checkbox list automatically. If you own its configuration, call `EditMode:ConfigureManagerTogglePanel({})` to enable the menu button, search and bulk actions. When a second compatible LibEQOL instance joins with toggles, an unconfigured host enables the menu automatically. Several addons using the same LibStub copy still count as one instance.

The host draws one panel and controls its position and labels. A configuration call replaces the settings for the entire instance. Addons contributing rows to an existing menu only need to register their own rows.

The panel opens 8 UI units to the right of the manager with the top edges aligned. To enable header dragging, use the following configuration instead of the empty table. Here `db` is your initialized SavedVariables table.

```lua
EditMode:ConfigureManagerTogglePanel({
    getPosition = function() return db.visibilityPanel end,
    setPosition = function(point, relativePoint, x, y)
        db.visibilityPanel = { point = point, relativePoint = relativePoint, x = x, y = y }
    end,
})
```

Save both anchor names exactly as received. New drags use `TOPLEFT` relative to the manager's `TOPRIGHT`, so expanding or collapsing the manager keeps the top offset stable. Existing custom anchors are honored. To return to the default, clear the stored position and reopen the menu.

See the [manager API](api#edit-mode-manager) for toggle callbacks, categories and panel options.
