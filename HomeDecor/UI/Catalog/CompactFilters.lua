local _, NS = ...

local CompactFilters = {}
NS.UI.CompactFilters = CompactFilters

local looks = {
  { "color", "Color" }, { "material", "Material" }, { "palette", "Palette" },
  { "shape", "Shape" }, { "style", "Style" },
  { "moreLooks", "More looks", {
    { "motif", "Motif" }, { "mood", "Mood" }, { "finish", "Finish" },
    { "glow", "Glow" }, { "culture", "Culture" }, { "place", "Place" },
  } },
}

local groups = {
  { "looks", "Looks", looks },
  { "source", "Source", { { "sourceType", "Source" } } },
  { "discovery", "Discovery", {
    { "expansion", "Expansion" }, { "zone", "Zone" }, { "profession", "Profession" },
    { "class", "Class" }, { "category", "Temporary Category" }, { "subcategory", "Subcategory" },
  } },
  { "appearance", "Appearance", { { "size", "Size" }, { "dyeability", "Dyeability" } } },
  { "acquisition", "Acquisition", {
    { "faction", "Faction" }, { "requirement", "Requirement" }, { "budgetCost", "Placement Budget" },
  } },
  { "preferences", "Preferences", {
    { "requiresReputation", "Requires reputation", true }, { "requiresRenown", "Requires renown", true },
    { "hidePvp", "Hide PvP rewards", true },
  } },
  { "completion", "Completion", {
    { "questCompleted", "Completed quest rewards", true }, { "achievementCompleted", "Earned achievements", true },
  } },
}

local function OptionParts(option)
  if type(option) == "table" then return option.value, NS.LT(option.label or option.value) end
  return option, NS.LT(option)
end

local function Matches(label, phrase)
  return label:lower():find(phrase, 1, true) ~= nil
end

function CompactFilters:Create(parent, refresh, resolveColor, close)
  local controls = NS.UI.Controls
  local query = NS.Systems.QueryState
  local panel = CreateFrame("Frame", nil, parent, "BackdropTemplate")
  panel:SetWidth(236)
  panel:SetClampedToScreen(true)
  panel:EnableMouse(true)
  controls:Backdrop(panel, controls.colors.background, controls.colors.border)
  panel:Hide()

  local header = CreateFrame("Frame", nil, panel, "BackdropTemplate")
  header:SetPoint("TOPLEFT", 6, -7)
  header:SetPoint("TOPRIGHT", -6, -7)
  header:SetHeight(38)
  controls:Backdrop(header, controls.colors.header, controls.colors.border)
  local title = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  title:SetPoint("LEFT", 10, 0)
  title:SetText(NS.LT("Filter Studio"))
  controls:TextColor(title, "accent")
  local closeButton = controls:CreateCloseButton(header, close, 22, 22)
  closeButton:SetPoint("RIGHT", -6, 0)

  local clearSearch
  local search = controls:CreateSearchBox(panel, {
    height = 22,
    rightInset = 26,
    placeholder = NS.LT("Find a filter..."),
    notifyProgrammatic = true,
    onChanged = function(edit)
      if not clearSearch then return end
      clearSearch:SetShown((edit:GetText() or "") ~= "")
      panel:Refresh(true)
    end,
  })
  search:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 2, -7)
  search:SetPoint("TOPRIGHT", header, "BOTTOMRIGHT", -2, -7)
  clearSearch = controls:CreateCloseButton(search, function() search:SetText("") end, 18, 18)
  clearSearch:SetPoint("RIGHT", -2, 0)
  clearSearch:Hide()

  local scroll = controls:CreateScrollFrame(panel)
  scroll:SetPoint("TOPLEFT", search, "BOTTOMLEFT", 0, -5)
  scroll:SetPoint("BOTTOMRIGHT", -7, 40)
  local content = CreateFrame("Frame", nil, scroll)
  content:SetSize(204, 1)
  controls:ConfigureScrollFrame(scroll, content, { step = 34 })

  local clear = controls:CreateButton(panel, NS.LT("Clear filters"), 102, 22)
  clear:SetPoint("BOTTOMLEFT", 8, 9)
  clear:SetScript("OnClick", function()
    query:ClearFacets()
    refresh()
  end)
  panel:HookScript("OnHide", function() search:ClearFocus() end)

  local buttons = {}
  local expanded = { active = true, looks = true, color = true }

  function panel:Refresh(resetScroll)
    local phrase = (search:GetText() or ""):lower():match("^%s*(.-)%s*$")
    local searching = phrase ~= ""
    local used, y = 0, 0
    local selectedColors = query:GetSelectedColors()
    local activeCount = query:GetActiveFilterCount(true)
    clear:SetEnabled(activeCount > 0)

    local function Button(label, indent, selected, action, color, column)
      used = used + 1
      local button = buttons[used]
      if not button then
        button = controls:CreateButton(content, "", 200, 22)
        local text = button:GetFontString()
        text:ClearAllPoints()
        text:SetPoint("LEFT", 7, 0)
        text:SetPoint("RIGHT", -5, 0)
        text:SetJustifyH("LEFT")
        text:SetWordWrap(false)
        button.swatch = button:CreateTexture(nil, "ARTWORK")
        button.swatch:SetPoint("TOPLEFT", 4, -4)
        button.swatch:SetPoint("BOTTOMRIGHT", -4, 4)
        button.check = button:CreateTexture(nil, "OVERLAY")
        button.check:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
        button.check:SetSize(18, 18)
        button.check:SetPoint("CENTER")
        button:SetScript("OnClick", function(self) if self.action then self.action() end end)
        button:HookScript("OnEnter", function(self)
          if not self.colorLabel then return end
          GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
          GameTooltip:SetText(self.colorLabel)
          GameTooltip:Show()
        end)
        button:HookScript("OnLeave", function(self) if self.colorLabel then GameTooltip:Hide() end end)
        controls:ForwardScrollWheel(button, scroll)
        buttons[used] = button
      end
      button:ClearAllPoints()
      button:SetPoint("TOPLEFT", content, "TOPLEFT", indent + (column or 0) * 27, -y)
      button:SetSize(color and 24 or 204 - indent, 22)
      button:SetText(color and "" or label)
      button.action = action
      button.colorLabel = color and label or nil
      button.swatch:SetShown(color ~= nil)
      button.check:SetShown(color ~= nil and selected)
      if color then button.swatch:SetColorTexture(resolveColor(color)) end
      button:SetEnabled(action ~= nil)
      controls:SetButtonSelected(button, selected)
      button:Show()
      if column == nil then y = y + 24 end
    end

    local function Heading(id, label, indent, active)
      local opened = searching or expanded[id]
      if searching then
        Button(label, indent, active)
      else
        Button((opened and "-  " or "+  ") .. label, indent, active, function()
          expanded[id] = not expanded[id]
          self:Refresh()
        end)
      end
      return opened
    end

    local function SelectValue(field, value, selected)
      if field == "color" then
        query:ToggleColor(value)
      else
        query:SetFilter(field, selected and "All" or value)
      end
      refresh()
    end

    local function RenderActive(nodes)
      for _, node in ipairs(nodes) do
        local field, label, children = node[1], NS.LT(node[2]), node[3]
        if type(children) == "table" then
          RenderActive(children)
        elseif children == true then
          if query:GetFilter(field, false) then
            Button("x  " .. label, 8, true, function()
              query:SetFlag(field, false)
              refresh()
            end)
          end
        elseif field == "color" then
          local colors = {}
          for color, selected in pairs(selectedColors) do
            if selected then colors[#colors + 1] = color end
          end
          table.sort(colors)
          for _, color in ipairs(colors) do
            Button("x  " .. label .. " / " .. NS.LT(color), 8, true, function() SelectValue(field, color, true) end)
          end
        else
          local value = query:GetFilter(field, "All")
          if value ~= "All" then
            local optionLabel = NS.LT(query:GetOptionLabel(field, value))
            Button("x  " .. label .. " / " .. optionLabel, 8, true, function() SelectValue(field, value, true) end)
          end
        end
      end
    end

    local function Build(node, inherited)
      local field, label, children = node[1], NS.LT(node[2]), node[3]
      local matched = inherited or Matches(label, phrase)
      local result = { field = field, label = label, children = {}, options = {}, flag = children == true }
      if type(children) == "table" then
        for _, child in ipairs(children) do
          local entry = Build(child, matched)
          if entry then
            result.children[#result.children + 1] = entry
            result.active = result.active or entry.active
          end
        end
        if matched or #result.children > 0 then return result end
      elseif result.flag then
        result.active = query:GetFilter(field, false) == true
        if matched then return result end
      else
        local current = query:GetFilter(field, "All")
        result.active = field == "color" and next(selectedColors) ~= nil or current ~= "All"
        if matched and not searching then return result end
        for _, option in ipairs(query:GetOptions(field)) do
          local value, optionLabel = OptionParts(option)
          if value ~= "All" and (matched or Matches(optionLabel, phrase)) then
            result.options[#result.options + 1] = { value, optionLabel }
          end
        end
        if matched or #result.options > 0 then return result end
      end
    end

    local function Values(entry, indent)
      local field = entry.field
      local options = entry.options
      if not searching then
        for _, option in ipairs(query:GetOptions(field)) do
          local value, label = OptionParts(option)
          if value ~= "All" then options[#options + 1] = { value, label } end
        end
      end
      local current = query:GetFilter(field, "All")
      local swatches = field == "color" and not searching
      local columns = math.floor((204 - indent) / 27)
      for index, option in ipairs(options) do
        local value, label = option[1], option[2]
        local selected = field == "color" and selectedColors[value] == true or current == value
        local action = function() SelectValue(field, value, selected) end
        local column = swatches and (index - 1) % columns or nil
        Button(swatches and label or ((selected and "[x]  " or "[ ]  ") .. label), indent, selected, action, swatches and value or nil, column)
        if swatches and (column == columns - 1 or index == #options) then y = y + 25 end
      end
      if #options == 0 then Button(NS.LT("No values available"), indent) end
    end

    local function Render(entry, indent)
      if entry.flag then
        Button((entry.active and "[x]  " or "[ ]  ") .. entry.label, indent, entry.active, function()
          query:SetFlag(entry.field, not entry.active)
          refresh()
        end)
      elseif #entry.children > 0 then
        if Heading(entry.field, entry.label, indent, entry.active) then
          if entry.field == "source" then
            Values(entry.children[1], indent + 8)
          else
            for _, child in ipairs(entry.children) do Render(child, indent + 8) end
          end
        end
      elseif Heading(entry.field, entry.label, indent, entry.active) then
        Values(entry, indent + 8)
      end
    end

    if activeCount > 0 and not searching and Heading("active", NS.LT("Active filters"), 0, false) then
      RenderActive(groups)
      y = y + 4
    end
    for _, group in ipairs(groups) do
      local entry = Build(group, false)
      if entry then Render(entry, 0) end
    end
    if used == 0 then Button(NS.LT("No matching filters"), 0) end
    for index = used + 1, #buttons do buttons[index]:Hide() end
    content:SetHeight(math.max(1, y))
    controls:SetScrollOffset(scroll, resetScroll and 0 or scroll:GetVerticalScroll(), false)
    controls:SyncScrollFrame(scroll)
  end

  return panel
end
