-- Load after LEMNavigation.lua and the private LibEQOL Edit Mode embed.
local _, addon = ...
local EditMode = assert(addon.LibEQOLEditMode, "Load LibEQOLEditModePrivate.xml first")
addon.InstallLEMQOLNavigation(EditMode)

local values = {}
local kinds = EditMode.SettingType
local host = CreateFrame("Frame", nil, UIParent)

local function group(id, name)
    return { kind = kinds.Collapsible, id = id, name = name }
end

local function setting(groupId, key, name, default, min, max)
    values[key] = default
    return {
        kind = type(default) == "boolean" and kinds.Checkbox or kinds.Slider,
        parentId = groupId,
        name = name,
        default = default,
        minValue = min,
        maxValue = max,
        valueStep = 1,
        get = function() return values[key] end,
        set = function(_, value) values[key] = value end,
    }
end

local settings = {
    group("general", "General"),
    setting("general", "width", "Bar width", 220, 100, 400),
    setting("general", "height", "Bar height", 24, 10, 48),
    setting("general", "preview", "Show preview", true),
    group("border", "Border"),
    setting("border", "border", "Show border", true),
    setting("border", "thickness", "Border thickness", 2, 1, 6),
    group("highlight", "Highlight"),
    setting("highlight", "highlight", "Highlight at full resource", true),
    group("label", "Label"),
    setting("label", "label", "Show resource label", true),
    setting("label", "fontSize", "Font size", 14, 8, 24),
    group("visibility", "Bar visibility"),
    setting("visibility", "combatOnly", "Only show in combat", false),
}

local categories = {
    { id = "bar", name = "Bar", groups = { "general", "border", "highlight" } },
    { id = "text", name = "Text", groups = { "label" } },
    { id = "visibility", name = "Visibility", groups = { "visibility" } },
}

local barSettings = {}
local barGroups = { general = true, border = true, highlight = true }
for _, row in ipairs(settings) do
    if barGroups[row.parentId or row.id] then
        barSettings[#barSettings + 1] = row
    end
end

SLASH_LIBEQOLFULLNAV1 = "/leqolnavfull"
SlashCmdList.LIBEQOLFULLNAV = function(mode)
    local tabsOnly = mode == "tabs"
    EditMode:HideStandaloneSettingsDialog(host)
    local _, err = EditMode:ShowStandaloneSettingsDialog(host, {
        title = "Resource Bar Settings",
        settings = tabsOnly and barSettings or settings,
        settingsNavigation = {
            width = 460,
            height = 385,
            scopeKey = tabsOnly and "tabs" or "categories",
            categories = tabsOnly and { categories[1] } or categories,
            showSearch = not tabsOnly,
            hideCategoryTitle = tabsOnly,
        },
        showReset = false,
        showSettingsReset = false,
        point = "CENTER",
    })
    if err then print(err) end
end
