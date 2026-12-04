-- Load after LibEQOLEditMode on a test addon, then run /leqolnavdemo.
local _, addon = ...
local EditMode = addon.LibEQOLEditMode or (LibStub and LibStub("LibEQOLEditMode-1.0", true))
assert(EditMode and EditMode.SetSettingsNavigationFactory, "This example requires LibEQOL 26 or newer")

local function makeAdapter(dialog)
    local adapter = {}
    local panel = CreateFrame("Frame", nil, dialog)
    panel:SetPoint("TOPLEFT", dialog, "TOPLEFT", 16, -42)
    panel:Hide()

    local search = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
    search:SetPoint("TOPLEFT", panel, "TOPLEFT", 6, 0)
    search:SetAutoFocus(false)
    search:SetHeight(22)
    search:SetScript("OnEscapePressed", search.ClearFocus)
    search:SetScript("OnEnterPressed", search.ClearFocus)

    local rows = CreateFrame("Frame", nil, panel)
    rows:SetPoint("TOPLEFT", panel, "TOPLEFT", 0, -58)
    local view = EditMode.internal:CreateSettingsView(rows)
    local empty = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    empty:SetPoint("TOPLEFT", rows, "TOPLEFT", 0, -4)

    local buttons = {}

    function adapter:Render()
        local query = search:GetText():lower()
        local settings = dialog:GetNavigationSettings() or {}
        local matches = {}

        for _, setting in ipairs(settings) do
            local category = self.categoryByGroup[setting.parentId]
            if category and view:IsSettingShown(setting) then
                local include = category == self.selected
                if query:find("%S") then
                    include = true
                    local label = (category.name .. " " .. setting.name):lower()
                    for word in query:gmatch("%S+") do
                        if not label:find(word, 1, true) then
                            include = false
                            break
                        end
                    end
                end
                if include then
                    matches[#matches + 1] = setting
                end
            end
        end

        view:Render(matches, dialog.selection)
        empty:SetText("No matching settings")
        empty:SetShown(#matches == 0)
        panel:SetHeight(58 + math.max(rows:GetHeight(), 22))
        dialog:SetHeight(panel:GetHeight() + 56)
    end

    search:SetScript("OnTextChanged", function()
        if adapter.active then adapter:Render() end
    end)

    function adapter:Activate(frame, options)
        local scope = options.scopeKey or dialog.mode
        local changed = not self.active or self.frame ~= frame
            or self.scopeKey ~= scope or self.stateKey ~= options.stateKey
            or self.categories ~= options.categories

        self.active = false
        self.frame, self.scopeKey, self.stateKey = frame, scope, options.stateKey
        self.categories = options.categories
        self.categoryByGroup = {}
        if changed then
            self.selected = self.categories[1]
            search:SetText("")
        end

        local width = options.width or 360
        dialog:SetWidth(width)
        panel:SetWidth(width - 32)
        rows:SetWidth(panel:GetWidth())
        search:SetWidth(panel:GetWidth() - 6)

        local buttonWidth = panel:GetWidth() / math.max(#self.categories, 1)
        for index, category in ipairs(self.categories) do
            local button = buttons[index] or CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
            buttons[index] = button
            button:ClearAllPoints()
            button:SetPoint("TOPLEFT", panel, "TOPLEFT", (index - 1) * buttonWidth, -28)
            button:SetSize(buttonWidth - 4, 22)
            button:SetText(category.name)
            button:SetScript("OnClick", function()
                self.selected = category
                search:ClearFocus()
                if search:GetText() == "" then self:Render() else search:SetText("") end
            end)
            button:Show()
            for _, group in ipairs(category.groups) do
                self.categoryByGroup[group] = category
            end
        end
        for index = #self.categories + 1, #buttons do buttons[index]:Hide() end

        self.active = true
        panel:Show()
        self:Render()
    end

    function adapter:Queue()
        if self.pending then return end
        local pending = {}
        self.pending = pending
        C_Timer.After(0, function()
            if self.pending ~= pending then return end
            self.pending = nil
            if self.active then self:Render() end
        end)
    end

    function adapter:Deactivate()
        self.active, self.pending = false, nil
        search:ClearFocus()
        view:Release()
        panel:Hide()
    end

    return adapter
end

EditMode:SetSettingsNavigationFactory(makeAdapter)

-- Demo data. Use your existing settings and group IDs in your own addon.
local host = CreateFrame("Frame", nil, UIParent)
local values = { border = true, glow = false, label = true, outline = false }
local function checkbox(key, name, group)
    return {
        kind = EditMode.SettingType.Checkbox,
        name = name,
        parentId = group,
        get = function() return values[key] end,
        set = function(_, value) values[key] = value end,
    }
end

local settings = {
    { kind = EditMode.SettingType.Collapsible, id = "bar", name = "Bar" },
    checkbox("border", "Show border", "bar"),
    checkbox("glow", "Show glow", "bar"),
    { kind = EditMode.SettingType.Collapsible, id = "text", name = "Text" },
    checkbox("label", "Show label", "text"),
    checkbox("outline", "Outline text", "text"),
}

local navigation = {
    width = 360,
    categories = {
        { name = "Appearance", groups = { "bar" } },
        { name = "Text", groups = { "text" } },
    },
}

SLASH_LIBEQOLNAVDEMO1 = "/leqolnavdemo"
SlashCmdList.LIBEQOLNAVDEMO = function()
    local _, err = EditMode:ShowStandaloneSettingsDialog(host, {
        title = "Navigation example",
        settings = settings,
        settingsNavigation = navigation,
        showReset = false,
        showSettingsReset = false,
    })
    if err then print(err) end
end
