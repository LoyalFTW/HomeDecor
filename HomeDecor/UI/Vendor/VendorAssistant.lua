local _, NS = ...

NS.UI = NS.UI or {}
local VendorAssistant = {}
NS.UI.VendorAssistant = VendorAssistant

local QUESTION_MARK_ICON = "Interface\\Icons\\INV_Misc_QuestionMark"

local function MerchantItemID(index)
  if type(_G.GetMerchantItemID) ~= "function" then return nil end
  local ok, itemID = pcall(_G.GetMerchantItemID, index)
  return ok and tonumber(itemID) or nil
end

local function MerchantInfo(index)
  local api = _G.C_MerchantFrame and _G.C_MerchantFrame.GetItemInfo
  if type(api) ~= "function" then return nil end
  local ok, info = pcall(api, index)
  if ok and type(info) == "table" then return info end
  return nil
end

local function FormatGold(value)
  if value <= 0 then return nil end
  local coins = NS.Systems.Cost and NS.Systems.Cost:FormatCoins(value)
  if coins then return coins end
  return tostring(value) .. " copper"
end

local function MerchantCosts(index, info, costCount)
  local costs = {}
  local price = info and tonumber(info.price) or 0
  if price > 0 then costs[#costs + 1] = { kind = "gold", amount = price, name = "gold" } end
  if costCount > 0 and type(_G.GetMerchantItemCostItem) ~= "function" then return nil end
  for costIndex = 1, costCount do
    local ok, texture, rawValue, link, currencyName = pcall(_G.GetMerchantItemCostItem, index, costIndex)
    local value = tonumber(rawValue)
    if not ok or not value or value <= 0 or type(link) ~= "string" then return nil end
    local currencyID
    local currencyAPI = _G.C_CurrencyInfo and _G.C_CurrencyInfo.GetCurrencyIDFromLink
    if currencyName and type(currencyAPI) == "function" then
      local idOK, id = pcall(currencyAPI, link)
      if idOK then currencyID = tonumber(id) end
    end
    if currencyID then
      costs[#costs + 1] = { kind = "currency", id = currencyID, amount = value, name = currencyName, icon = texture }
    else
      local itemID = tonumber(link:match("item:(%d+)"))
      if not itemID then return nil end
      local itemName = link:match("%[([^%]]+)%]") or ("item " .. tostring(itemID))
      costs[#costs + 1] = { kind = "item", id = itemID, amount = value, name = itemName, icon = texture }
    end
  end
  return #costs > 0 and costs or nil
end

local function FormatCosts(costs, quantity)
  local parts = {}
  for _, cost in ipairs(costs or {}) do
    local amount = cost.amount * (quantity or 1)
    if cost.kind == "gold" then
      local text = FormatGold(amount)
      if text then parts[#parts + 1] = text end
    else
      local icon = tonumber(cost.icon) and ("|T" .. tostring(cost.icon) .. ":14:14|t ") or ""
      parts[#parts + 1] = icon .. tostring(amount) .. " " .. tostring(cost.name or cost.kind)
    end
  end
  return table.concat(parts, " + ")
end

local function ProfileState()
  local profile = NS.Systems.Database:GetProfile()
  if not profile then return nil end
  profile.vendorAssistant = type(profile.vendorAssistant) == "table" and profile.vendorAssistant or {}
  if profile.vendorAssistant.view ~= "shopping" then profile.vendorAssistant.view = "vendor" end
  return profile.vendorAssistant
end

local function CurrentNPCID()
  if not _G.UnitGUID or not _G.strsplit then return nil end
  local ok, guid = pcall(_G.UnitGUID, "npc")
  if not ok or type(guid) ~= "string" then return nil end
  if _G.issecretvalue and _G.issecretvalue(guid) then return nil end
  if _G.canaccessvalue and not _G.canaccessvalue(guid) then return nil end
  local splitOK, unitType, _, _, _, _, npcID = pcall(_G.strsplit, "-", guid)
  if not splitOK then return nil end
  if unitType ~= "Creature" and unitType ~= "Vehicle" then return nil end
  return tonumber(npcID)
end

local function RecordsForMerchant(npcID)
  local records = npcID and NS.Systems.VendorIndex:Get(npcID)
  if records and #records > 0 then return records end
  local out, seen = {}, {}
  local count = type(_G.GetMerchantNumItems) == "function" and tonumber(_G.GetMerchantNumItems()) or 0
  for index = 1, count do
    local itemID = MerchantItemID(index)
    local candidates = itemID and NS.Systems.VendorIndex:GetByItem(itemID)
    local record
    if not record and candidates then
      record = candidates[1]
      for _, candidate in ipairs(candidates) do
        if npcID and tonumber(candidate.sourceID) == npcID then record = candidate break end
      end
    end
    local key = record and record.storageKey
    if key and not seen[key] then
      seen[key] = true
      out[#out + 1] = record
    end
  end
  return #out > 0 and out or nil
end

function VendorAssistant:GetListRecord(itemID, id, npcID)
  local lists = NS.Systems.Lists
  local catalog = NS.Systems.Catalog
  local cache = self.listCache
  if not cache or cache.revision ~= lists.revision or cache.catalogRevision ~= catalog.revision or cache.listID ~= id or cache.npcID ~= npcID then
    local entry = id and lists:Get(id) or lists:GetActive()
    cache = { revision = lists.revision, catalogRevision = catalog.revision, listID = id, npcID = npcID, items = {} }
    for key, enabled in pairs(entry and entry.keys or {}) do
      local record = enabled and catalog.byID[key]
      local item = record and tonumber(record.itemID)
      if item then
        local previous = cache.items[item]
        if not previous or (npcID and tonumber(record.sourceID) == npcID and tonumber(previous.record.sourceID) ~= npcID) then
          cache.items[item] = { record = record, quantity = math.max(1, tonumber(entry.quantities and entry.quantities[key]) or 1) }
        end
      end
    end
    self.listCache = cache
  end
  local found = cache.items[tonumber(itemID)]
  return found and found.record, found and found.quantity or 0
end

local function Preview(record)
  local itemID = record and (record.itemID or record.id)
  if itemID and _G.DressUpItemLink and pcall(_G.DressUpItemLink, "item:" .. tostring(itemID)) then return end
  NS.UI.CatalogView:Open("tracked")
  NS.UI.Inspector:Show(record)
end

local Controls = NS.UI.Controls
local Lists = NS.Systems.Lists
local Queue = NS.Systems.ShoppingBuyQueue
local L, F = NS.LT, NS.LF
local PAGE_SIZE = 8
local PANEL_ROWS = 5

local function Label(parent, width, role, font)
  local text = parent:CreateFontString(nil, "OVERLAY", font or "GameFontHighlightSmall")
  text:SetWidth(width)
  text:SetWordWrap(false)
  text:SetJustifyH("LEFT")
  Controls:TextColor(text, role or "text")
  return text
end

local function Button(parent, text, width, height, click)
  local button = Controls:CreateButton(parent, text, width, height)
  button.text:SetWidth(width - 6)
  button.text:SetWordWrap(false)
  button:SetScript("OnClick", click)
  return button
end

local function Field(parent, width)
  local box = CreateFrame("EditBox", nil, parent, "BackdropTemplate")
  box:SetSize(width, 28)
  box:SetAutoFocus(false)
  box:SetFontObject(GameFontHighlight)
  box:SetTextInsets(4, 4, 0, 0)
  box:SetJustifyH("CENTER")
  Controls:Backdrop(box, Controls.colors.background, Controls.colors.border)
  box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
  box:SetScript("OnHide", function(self) self:ClearFocus() end)
  return box
end

local function Hint(button, value)
  button:HookScript("OnEnter", function(self)
    local text = value
    if type(text) == "function" then text = text(self) end
    if not text or text == "" or not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(text)
    GameTooltip:Show()
  end)
  button:HookScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
end

local function ItemCosts(index)
  local count = 0
  if _G.GetMerchantItemCostInfo then
    local ok, value = pcall(_G.GetMerchantItemCostInfo, index)
    if not ok then return nil end
    count = tonumber(value) or 0
  end
  local info = MerchantInfo(index)
  if not info then return nil end
  return MerchantCosts(index, info, count)
end

function VendorAssistant:GetOrder(fresh)
  local cached = self.order
  local catalog = NS.Systems.Catalog
  if not fresh and cached and cached.revision == Lists.revision and cached.catalog == catalog.revision then return cached end
  local list, id = Lists:GetActive()
  local order = { list = list, id = id, revision = Lists.revision, catalog = catalog.revision,
    goods = {}, records = {}, rows = {}, totals = {}, total = 0, skipped = 0 }
  local sums = {}
  local count = _G.GetMerchantNumItems and tonumber(_G.GetMerchantNumItems()) or 0
  for index = 1, count do
    local itemID = MerchantItemID(index)
    if itemID and not order.goods[itemID] then
      local record, quantity = self:GetListRecord(itemID, id, self.npcID)
      local row = { index = index, itemID = itemID, record = record, quantity = quantity }
      order.goods[itemID] = row
      if record and quantity > 0 then
        order.records[#order.records + 1] = record
        row.costs = ItemCosts(index)
        if row.costs then
          order.rows[#order.rows + 1] = row
          order.total = order.total + quantity
          for _, cost in ipairs(row.costs) do
            local key = cost.kind .. ":" .. tostring(cost.id or 0)
            local sum = sums[key]
            if not sum then
              sum = { kind = cost.kind, id = cost.id, name = cost.name, icon = cost.icon, amount = 0 }
              sums[key] = sum
              order.totals[#order.totals + 1] = sum
            end
            sum.amount = sum.amount + cost.amount * quantity
          end
        else
          order.skipped = order.skipped + 1
        end
      end
    end
  end
  self.order = order
  return order
end

local function SameOrder(a, b)
  if not a or a.id ~= b.id or a.revision ~= b.revision or #a.rows ~= #b.rows or a.skipped ~= b.skipped then return false end
  for i, row in ipairs(a.rows) do
    local other = b.rows[i]
    if row.itemID ~= other.itemID or row.index ~= other.index or row.quantity ~= other.quantity or #row.costs ~= #other.costs then return false end
    for j, cost in ipairs(row.costs) do
      local nextCost = other.costs[j]
      if cost.kind ~= nextCost.kind or cost.id ~= nextCost.id or cost.amount ~= nextCost.amount then return false end
    end
  end
  return true
end

function VendorAssistant:Select(record)
  self.selected = record
  self.frame.quantity:ClearFocus()
  self.frame.draftKey = nil
  self:Refresh()
end

local function CreateSlot(frame, index)
  local slot = Button(frame, "", 82, 66, function(self, mouse)
    local record = self.record
    if not record or NS.UI.ItemInteractions:HandleClick(record) then return end
    if mouse == "RightButton" then
      NS.Systems.Navigation:Open(record)
    elseif VendorAssistant.selected == record then
      Preview(record)
    else
      VendorAssistant:Select(record)
    end
  end)
  slot:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  if index <= 4 then
    slot:SetPoint("TOPLEFT", 10 + (index - 1) * 88, -120)
  else
    slot:SetPoint("TOPLEFT", frame.slots[index - 4], "BOTTOMLEFT", 0, -6)
  end
  slot.icon = slot:CreateTexture(nil, "ARTWORK")
  slot.icon:SetPoint("CENTER")
  slot.icon:SetSize(54, 54)
  slot.check = slot:CreateTexture(nil, "OVERLAY")
  slot.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
  slot.check:SetPoint("TOPLEFT", 1, -1)
  slot.check:SetSize(19, 19)
  slot.star = slot:CreateTexture(nil, "OVERLAY")
  NS.UI.FavoriteStar:Apply(slot.star, true)
  slot.star:SetPoint("TOPRIGHT", -3, -3)
  slot.star:SetSize(16, 16)
  local badge = CreateFrame("Frame", nil, slot, "BackdropTemplate")
  badge:SetPoint("BOTTOMRIGHT", -2, 2)
  badge:SetHeight(18)
  Controls:Backdrop(badge, Controls.colors.panel, Controls.colors.accent)
  badge.text = Label(badge, 44, "accent")
  badge.text:SetPoint("CENTER")
  badge.text:SetJustifyH("CENTER")
  slot.badge = badge
  slot:HookScript("OnEnter", function(self) NS.UI.ItemTooltip:Show(self, self.record, "vendorGrid") end)
  slot:HookScript("OnLeave", function() NS.UI.ItemTooltip:Hide() end)
  return slot
end

local function LayoutGrid(frame)
  local height = math.max(42, math.floor((frame:GetHeight() - 286) / 2))
  for _, slot in ipairs(frame.slots) do
    slot:SetHeight(height)
    local size = math.min(64, height - 8)
    slot.icon:SetSize(size, size)
  end
end

local function ChangeView(view)
  local state = ProfileState()
  if not state then return end
  state.view = view
  VendorAssistant.page = 1
  VendorAssistant:Select(nil)
end

local function Page(delta)
  VendorAssistant.page = VendorAssistant.page + delta
  VendorAssistant:Select(nil)
end

local function Draft(frame)
  local raw = frame.quantity:GetText()
  local n = tonumber(raw)
  if raw:match("^%d+$") and n >= 1 and n <= 9999 then return n end
end

local function UpdateDraft(frame)
  local n = Draft(frame)
  local record = VendorAssistant.selected
  local valid = n and record and not Queue:IsRunning()
  frame.save:SetEnabled(valid and true or false)
  if not record then frame.subtotal:SetText("") return end
  frame.subtotal:SetText(not n and L("Enter 1–9,999") or FormatCosts(frame.costs, n))
  Controls:TextColor(frame.subtotal, n and "accent" or "danger")
end

local function SaveQuantity()
  local self = VendorAssistant
  local frame = self.frame
  local n = Draft(frame)
  if not n or not self.selected or Queue:IsRunning() then return end
  frame.quantity:ClearFocus()
  local order = self:GetOrder()
  local record = self:GetListRecord(self.selected.itemID, order.id, self.npcID) or self.selected
  if not order.id then
    self:OpenPanel("create", nil, { record = record, quantity = n })
    return
  end
  Lists:SetQuantity(record, n, order.id)
end

local function CreateDetail(frame)
  local detail = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  detail:SetPoint("BOTTOMLEFT", 10, 60)
  detail:SetSize(346, 94)
  Controls:Backdrop(detail, Controls.colors.panel, Controls.colors.border)
  frame.detail = detail
  frame.name = Label(detail, 292, "text", "GameFontNormal")
  frame.name:SetPoint("TOPLEFT", 10, -9)
  frame.favorite = NS.UI.FavoriteStar:Create(detail, 20)
  frame.favorite:SetPoint("TOPRIGHT", -10, -6)
  frame.meta = Label(detail, 216, "muted")
  frame.meta:SetPoint("TOPLEFT", 10, -33)
  frame.subtotal = Label(detail, 108, "accent")
  frame.subtotal:SetPoint("TOPRIGHT", -10, -33)
  frame.subtotal:SetJustifyH("RIGHT")
  frame.locked = Label(detail, 52, "muted")
  frame.locked:SetPoint("BOTTOMLEFT", 40, 17)
  frame.locked:SetJustifyH("CENTER")
  frame.quantity = Field(detail, 52)
  frame.quantity:SetPoint("BOTTOMLEFT", 40, 9)
  frame.quantity:SetScript("OnEnterPressed", SaveQuantity)
  frame.quantity:SetScript("OnEscapePressed", function() VendorAssistant:Select(VendorAssistant.selected) end)
  frame.steps = {}
  local function Step(text, x, width, delta, preset)
    local button = Button(detail, text, width, 28, function()
      local value = preset or math.max(1, math.min(9999, (Draft(frame) or 1) + delta))
      frame.quantity:SetText(tostring(value))
    end)
    button:SetPoint("BOTTOMLEFT", x, 9)
    frame.steps[#frame.steps + 1] = button
  end
  Step("-", 9, 27, -1)
  Step("+", 96, 27, 1)
  Step("10", 130, 33, nil, 10)
  Step("100", 167, 39, nil, 100)
  frame.save = Button(detail, L("Add"), 122, 28, SaveQuantity)
  frame.save:SetPoint("BOTTOMRIGHT", -9, 9)
  Controls:SetButtonSelected(frame.save, true)
  frame.quantity:SetScript("OnTextChanged", function() UpdateDraft(frame) end)
  Hint(frame.save, function() return frame.subtotal:GetText() end)
end

local function PanelPage(delta)
  local panel = VendorAssistant.frame.panel
  panel.page = panel.page + delta
  VendorAssistant:RenderPanel()
end

local function ClosePanel()
  VendorAssistant.frame.panel:Hide()
end

local function ConfirmPanel()
  local self = VendorAssistant
  local panel = self.frame.panel
  if not panel:IsShown() or Queue:IsRunning() then return end
  local mode = panel.mode
  if mode == "lists" then
    self:OpenPanel("create")
  elseif mode == "review" then
    local shown = panel.order
    local current = self:GetOrder(true)
    if not SameOrder(shown, current) then
      self:Refresh()
      Controls:TextColor(panel.message, "danger")
      panel.message:SetText(L("Order changed. Review it again."))
      return
    end
    if current.total == 0 or current.total > Queue.MAX_PURCHASES then return end
    local ok, err = Queue:Start(current.rows, current.id)
    if ok then
      ClosePanel()
    else
      Controls:TextColor(panel.message, "danger")
      panel.message:SetText(err)
    end
  elseif mode == "delete" then
    local entry = Lists:Get(panel.id)
    if entry and entry.name == panel.original and panel.revision == Lists.revision then
      local id = panel.id
      ClosePanel()
      Lists:Delete(id)
      self:OpenPanel("lists")
    else
      self:OpenPanel("lists")
    end
  else
    local name = panel.input:GetText():match("^%s*(.-)%s*$")
    if name == "" then panel.message:SetText(L("Enter a list name.")) return end
    local store = Lists:GetStore()
    for id, entry in pairs(store.entries) do
      if id ~= panel.id and entry.name == name then panel.message:SetText(L("That list name is already in use.")) return end
    end
    local pending, id = panel.pending, panel.id
    ClosePanel()
    if mode == "rename" then
      Lists:Rename(name, id)
      self:OpenPanel("lists")
    elseif mode == "create" then
      local _, created = Lists:Create(name)
      if pending and created then Lists:SetQuantity(pending.record, pending.quantity, created) end
    end
  end
end

local function CreatePanelRow(panel, index)
  local row = Button(panel, "", 332, 34, function(self)
    if panel.mode == "review" then
      ClosePanel()
      ProfileState().view = "shopping"
      VendorAssistant.page = math.ceil(self.index / PAGE_SIZE)
      VendorAssistant:Select(self.record)
    elseif not Queue:IsRunning() then
      ClosePanel()
      Lists:SetActive(self.id)
    end
  end)
  row:SetPoint("TOPLEFT", 12, -46 - (index - 1) * 38)
  row.text:ClearAllPoints()
  row.text:SetPoint("LEFT", 7, 0)
  row.text:SetJustifyH("LEFT")
  row.rename = Button(row, L("Rename"), 62, 24, function()
    VendorAssistant:OpenPanel("rename", row.id)
  end)
  row.rename:SetPoint("RIGHT", -68, 0)
  row.delete = Button(row, L("Delete"), 58, 24, function()
    VendorAssistant:OpenPanel("delete", row.id)
  end)
  row.delete:SetPoint("RIGHT", -5, 0)
  Controls:TextColor(row.delete.text, "danger")
  row.cost = Label(row, 104, "accent")
  row.cost:SetPoint("RIGHT", -37, 0)
  row.cost:SetJustifyH("RIGHT")
  row.remove = Button(row, "x", 25, 24, function()
    if not Queue:IsRunning() and panel.order and row.record then
      Lists:Remove(row.record, panel.order.id)
    end
  end)
  row.remove:SetPoint("RIGHT", -5, 0)
  Hint(row.remove, L("Remove from list"))
  Hint(row, function(self) return self.fullText end)
  return row
end

local function CreatePanel(frame)
  local panel = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  frame.panel = panel
  panel:SetPoint("TOPLEFT", 5, -42)
  panel:SetPoint("BOTTOMRIGHT", -5, 5)
  panel:SetFrameLevel(frame:GetFrameLevel() + 30)
  panel:EnableMouse(true)
  Controls:Backdrop(panel, Controls.colors.background, Controls.colors.border)
  panel.title = Label(panel, 330, "accent", "GameFontNormal")
  panel.title:SetPoint("TOPLEFT", 13, -14)
  panel.input = Field(panel, 326)
  panel.input:SetPoint("TOP", 0, -60)
  panel.input:SetScript("OnEscapePressed", ClosePanel)
  panel.input:SetScript("OnEnterPressed", ConfirmPanel)
  panel.prompt = Label(panel, 322, "text", "GameFontHighlight")
  panel.prompt:SetPoint("TOP", 0, -60)
  panel.prompt:SetWordWrap(true)
  panel.prompt:SetHeight(136)
  panel.rows = {}
  for i = 1, PANEL_ROWS do panel.rows[i] = CreatePanelRow(panel, i) end
  panel.prev = Button(panel, "<", 26, 24, function() PanelPage(-1) end)
  panel.prev:SetPoint("TOPLEFT", 12, -238)
  panel.next = Button(panel, ">", 26, 24, function() PanelPage(1) end)
  panel.next:SetPoint("TOPLEFT", 104, -238)
  panel.counter = Label(panel, 62, "muted")
  panel.counter:SetPoint("LEFT", panel.prev, "RIGHT", 2, 0)
  panel.counter:SetJustifyH("CENTER")
  panel.total = Label(panel, 204, "accent")
  panel.total:SetPoint("TOPRIGHT", -12, -244)
  panel.total:SetJustifyH("RIGHT")
  panel.message = Label(panel, 326, "danger")
  panel.message:SetPoint("BOTTOM", 0, 51)
  panel.message:SetHeight(42)
  panel.message:SetWordWrap(true)
  panel.back = Button(panel, L("Back"), 92, 30, ClosePanel)
  panel.back:SetPoint("BOTTOMLEFT", 12, 12)
  panel.confirm = Button(panel, "", 208, 30, ConfirmPanel)
  panel.confirm:SetPoint("BOTTOMRIGHT", -12, 12)
  Hint(panel.confirm, function() return panel.mode == "review" and FormatCosts(panel.order.totals) or "" end)
  panel:SetScript("OnHide", function(self)
    self.input:ClearFocus()
    self.pending, self.order, self.mode = nil, nil, nil
  end)
  panel:Hide()
end

function VendorAssistant:OpenPanel(mode, id, pending)
  if Queue:IsRunning() then return end
  local frame = self.frame
  local panel = frame.panel
  local entry = id and Lists:Get(id)
  if id and not entry then return end
  frame.quantity:ClearFocus()
  panel.mode, panel.id, panel.pending = mode, id, pending
  panel.original = entry and entry.name
  panel.revision = Lists.revision
  panel.page = 1
  panel.input:SetText(mode == "rename" and entry.name or "")
  panel:Show()
  self:RenderPanel()
  if panel.input:IsShown() then
    panel.input:SetFocus()
    panel.input:HighlightText()
  end
end

function VendorAssistant:RenderPanel()
  local panel = self.frame.panel
  local mode = panel.mode
  if not mode or not panel:IsShown() then return end
  if Queue:IsRunning() then ClosePanel() return end
  local review = mode == "review"
  local manage = mode == "lists"
  local order = self:GetOrder()
  local store = Lists:GetStore()
  local entries = review and order.records or manage and store.order or {}
  local pages = math.max(1, math.ceil(#entries / PANEL_ROWS))
  panel.page = math.min(pages, math.max(1, panel.page))
  panel.order = order
  panel.prev:SetShown(pages > 1)
  panel.next:SetShown(pages > 1)
  panel.counter:SetShown(pages > 1)
  panel.prev:SetEnabled(panel.page > 1)
  panel.next:SetEnabled(panel.page < pages)
  panel.counter:SetText(panel.page .. " / " .. pages)
  panel.input:SetShown(mode == "rename" or mode == "create")
  panel.prompt:SetShown(mode == "delete" or ((review or manage) and #entries == 0))
  Controls:TextColor(panel.message, "danger")
  panel.message:SetText("")
  panel.total:SetText("")
  panel.confirm:SetEnabled(true)
  Controls:SetButtonSelected(panel.confirm, mode ~= "delete")
  Controls:TextColor(panel.confirm.text, mode == "delete" and "danger" or "text")
  if review then
    panel.title:SetText(L("Review order") .. "  -  " .. (order.list and order.list.name or ""))
    panel.prompt:SetText(L("No active Shopping List items are sold here."))
    panel.total:SetText(FormatCosts(order.totals))
    panel.confirm:SetText(F("Buy (%d)", order.total))
    panel.confirm:SetEnabled(order.total > 0 and order.total <= Queue.MAX_PURCHASES)
    if order.total > Queue.MAX_PURCHASES then
      panel.message:SetText(F("Buy up to %d items at a time.", Queue.MAX_PURCHASES))
    elseif order.skipped > 0 then
      panel.message:SetText(F("%d unsupported item(s) will be skipped.", order.skipped))
    else
      local balance = _G.GetMoney()
      for _, cost in ipairs(order.totals) do
        if cost.kind == "gold" then balance = balance - cost.amount end
      end
      if balance < 0 then
        panel.message:SetText(L("Not enough gold."))
        panel.confirm:SetEnabled(false)
      else
        panel.message:SetText(L("Gold remaining") .. "  " .. (FormatGold(balance) or "0"))
        Controls:TextColor(panel.message, "muted")
      end
    end
  elseif manage then
    panel.title:SetText(L("Shopping lists"))
    panel.prompt:SetText(L("No lists yet"))
    panel.confirm:SetText(L("+ New Shopping List"))
  elseif mode == "delete" then
    panel.title:SetText(L("Delete list?"))
    panel.prompt:SetText(F('Delete "%s" and all its entries? This cannot be undone.', panel.original))
    panel.confirm:SetText(L("Delete"))
  else
    panel.title:SetText(mode == "rename" and L("Rename list") or L("New shopping list"))
    panel.confirm:SetText(mode == "rename" and L("Save") or L("Create"))
  end
  for i, row in ipairs(panel.rows) do
    local index = (panel.page - 1) * PANEL_ROWS + i
    local entry = entries[index]
    row:SetShown(entry ~= nil)
    row.record, row.id = nil, nil
    if entry then
      row.index = index
      row.rename:SetShown(manage)
      row.delete:SetShown(manage)
      row.remove:SetShown(review)
      row.cost:SetShown(review)
      row.text:SetWidth(182)
      Controls:SetButtonSelected(row, manage and entry == order.id)
      if review then
        local item = order.goods[tonumber(entry.itemID)]
        row.record = entry
        local name = NS.Systems.Housing:GetDisplay(entry)
        local text = item.quantity .. " x " .. name
        local cost = item.costs and FormatCosts(item.costs, item.quantity) or L("Skipped")
        row:SetText(text)
        row.cost:SetText(cost)
        row.fullText = text .. "  -  " .. cost
      else
        row.id = entry
        row.fullText = store.entries[entry].name
        row:SetText(row.fullText)
      end
    end
  end
end

function VendorAssistant:Create()
  if self.frame then return self.frame end
  local tab = CreateFrame("Button", nil, UIParent, "BackdropTemplate")
  tab:SetSize(28, 142)
  tab:SetPoint("TOPLEFT", _G.MerchantFrame or UIParent, "TOPRIGHT", 0, -50)
  tab:SetFrameStrata("DIALOG")
  tab:SetFrameLevel(((_G.MerchantFrame and _G.MerchantFrame:GetFrameLevel()) or 1) + 12)
  NS.UI.Controls:Backdrop(tab, NS.UI.Controls.colors.panel, NS.UI.Controls.colors.border)
  tab.label = tab:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  tab.label:SetPoint("CENTER", 0, 8)
  tab.label:SetText("H\nO\nM\nE\n\nD\nE\nC\nO\nR")
  NS.UI.Controls:TextColor(tab.label, "accent")
  tab.arrow = tab:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  tab.arrow:SetPoint("BOTTOM", 0, 5)
  tab:Hide()
  local frame = CreateFrame("Frame", "HomeDecorVendorAssistant", UIParent, "BackdropTemplate")
  local merchant = _G.MerchantFrame
  frame:SetWidth(366)
  frame:SetPoint("TOPLEFT", merchant, "TOPRIGHT", 2, 0)
  frame:SetPoint("BOTTOMLEFT", merchant, "BOTTOMRIGHT", 2, 0)
  frame:SetFrameStrata("DIALOG")
  frame:SetFrameLevel(110)
  frame:SetToplevel(true)
  frame:SetClampedToScreen(true)
  frame:EnableMouse(true)
  Controls:Backdrop(frame, Controls.colors.background, Controls.colors.border)
  local header = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  header:SetPoint("TOPLEFT", 1, -1)
  header:SetSize(364, 39)
  Controls:Backdrop(header, Controls.colors.header, Controls.colors.border)
  local crest = header:CreateTexture(nil, "ARTWORK")
  crest:SetTexture("Interface\\AddOns\\HomeDecor\\Media\\UI\\DecorBadgeCottage")
  crest:SetSize(28, 28)
  crest:SetPoint("LEFT", 8, 0)
  local title = Label(header, 138, "accent", "GameFontNormalLarge")
  title:SetPoint("LEFT", 42, 0)
  title:SetText("Home Decor")
  frame.count = Label(header, 140, "muted")
  frame.count:SetPoint("RIGHT", -42, 0)
  frame.count:SetJustifyH("RIGHT")
  local close = Controls:CreateCloseButton(header, function() VendorAssistant:SetOpen(false) end, 24, 24)
  close:SetPoint("RIGHT", -7, 0)
  local function Manage() VendorAssistant:OpenPanel("lists") end
  frame.prevList = Button(frame, "<", 26, 28, function() Lists:Cycle(-1) end)
  frame.prevList:SetPoint("TOPLEFT", 10, -47)
  frame.listName = Button(frame, "", 181, 28, Manage)
  frame.listName:SetPoint("TOPLEFT", 40, -47)
  Hint(frame.listName, function(button) return button:GetText() end)
  frame.nextList = Button(frame, ">", 26, 28, function() Lists:Cycle(1) end)
  frame.nextList:SetPoint("TOPLEFT", 225, -47)
  frame.manage = Button(frame, L("Lists"), 70, 28, Manage)
  frame.manage:SetPoint("TOPLEFT", 255, -47)
  frame.newList = Button(frame, "+", 27, 28, function() VendorAssistant:OpenPanel("create") end)
  frame.newList:SetPoint("TOPLEFT", 329, -47)
  Hint(frame.newList, L("+ New Shopping List"))
  frame.vendor = Button(frame, "", 108, 26, function() ChangeView("vendor") end)
  frame.vendor:SetPoint("TOPLEFT", 10, -84)
  frame.shopping = Button(frame, "", 110, 26, function() ChangeView("shopping") end)
  frame.shopping:SetPoint("TOPLEFT", 122, -84)
  frame.prev = Button(frame, "<", 26, 26, function() Page(-1) end)
  frame.prev:SetPoint("TOPLEFT", 244, -84)
  frame.next = Button(frame, ">", 26, 26, function() Page(1) end)
  frame.next:SetPoint("TOPRIGHT", -10, -84)
  frame.counter = Label(frame, 60, "muted")
  frame.counter:SetPoint("LEFT", frame.prev, "RIGHT", 0, 0)
  frame.counter:SetJustifyH("CENTER")
  frame.slots = {}
  for i = 1, PAGE_SIZE do frame.slots[i] = CreateSlot(frame, i) end
  frame:SetScript("OnSizeChanged", LayoutGrid)
  LayoutGrid(frame)
  CreateDetail(frame)
  frame.summary = Label(frame, 202, "muted")
  frame.summary:SetPoint("BOTTOMLEFT", 12, 34)
  frame.total = Label(frame, 202, "accent", "GameFontHighlight")
  frame.total:SetPoint("BOTTOMLEFT", 12, 13)
  frame.review = Button(frame, "", 136, 36, function()
    if Queue:IsRunning() then Queue:Cancel("cancelled by player") return end
    VendorAssistant:GetOrder(true)
    VendorAssistant:OpenPanel("review")
  end)
  frame.review:SetPoint("BOTTOMRIGHT", -10, 11)
  Hint(frame.review, function() return frame.total:GetText() end)
  CreatePanel(frame)
  frame:SetScript("OnHide", function() frame.panel:Hide() frame.quantity:ClearFocus() end)
  frame:Hide()
  tab:SetScript("OnClick", function() VendorAssistant:SetOpen(true) end)
  Hint(tab, L("Open or close Home Decor"))
  tab.arrow:SetText(">")
  self.tab = tab
  self.frame = frame
  return frame
end

function VendorAssistant:SetOpen(open)
  self.open = open == true and self.records ~= nil
  self.tab:SetShown(not self.open and self.records ~= nil)
  self.frame:SetShown(self.open)
  if self.open then self:Refresh() end
end

local function Owned(record)
  local owned = NS.Systems.Collection:IsItemOwned(record.itemID)
  if owned ~= nil then return owned end
  local _, _, collected = NS.Systems.Housing:GetDisplay(record)
  return collected == true
end

function VendorAssistant:Refresh()
  local frame = self.frame
  if not frame or not frame:IsShown() or not self.records then return end
  local order = self:GetOrder()
  local state = ProfileState()
  if not state then return end
  if frame.listID ~= order.id then
    frame.listID = order.id
    frame.draftKey = nil
    self.page = 1
  end
  if #order.records == 0 then state.view = "vendor" end
  local shopping = state.view == "shopping"
  local records = shopping and order.records or self.records
  local pages = math.max(1, math.ceil(#records / PAGE_SIZE))
  self.page = math.max(1, math.min(self.page or 1, pages))
  local offset = (self.page - 1) * PAGE_SIZE
  local collected, visible = 0, false
  local ownership = {}
  for _, record in ipairs(self.records) do
    ownership[record] = Owned(record)
    if ownership[record] then collected = collected + 1 end
  end
  for index = offset + 1, math.min(offset + PAGE_SIZE, #records) do
    if records[index] == self.selected then visible = true end
  end
  if not visible then self.selected = records[offset + 1] end
  local running = Queue:IsRunning()
  local store = Lists:GetStore()
  local cycle = not running and store and #store.order > 1
  frame.prevList:SetEnabled(cycle == true)
  frame.nextList:SetEnabled(cycle == true)
  frame.listName:SetEnabled(not running)
  frame.manage:SetEnabled(not running)
  frame.newList:SetEnabled(not running)
  frame.listName:SetText(order.list and order.list.name or L("+ New Shopping List"))
  frame.count:SetText(F("%d / %d collected", collected, #self.records))
  frame.vendor:SetText(F("Vendor (%d)", #self.records))
  frame.shopping:SetText(F("On list (%d)", #order.records))
  frame.shopping:SetEnabled(#order.records > 0)
  Controls:SetButtonSelected(frame.vendor, not shopping)
  Controls:SetButtonSelected(frame.shopping, shopping)
  frame.prev:SetEnabled(self.page > 1)
  frame.next:SetEnabled(self.page < pages)
  frame.counter:SetText(self.page .. " / " .. pages)
  for i, slot in ipairs(frame.slots) do
    local record = records[offset + i]
    slot.record = record
    slot:SetShown(record ~= nil)
    if record then
      local icon = NS.Systems.ItemResolver:GetIcon(record.itemID)
      if not icon or icon == QUESTION_MARK_ICON or tonumber(icon) == 134400 then
        local _, fallback = NS.Systems.Housing:GetDisplay(record)
        icon = fallback or icon
      end
      local _, n = self:GetListRecord(record.itemID, order.id, self.npcID)
      slot.icon:SetTexture(icon or QUESTION_MARK_ICON)
      if ownership[record] == nil then ownership[record] = Owned(record) end
      slot.check:SetShown(ownership[record])
      slot.star:SetShown(NS.Systems.Favorites:IsFavorite(record))
      slot.badge:SetShown(n > 0)
      slot.badge:SetWidth(16 + #tostring(n) * 8)
      slot.badge.text:SetText("x" .. n)
      Controls:SetButtonSelected(slot, record == self.selected)
    end
  end
  local record = self.selected
  frame.detail:SetShown(record ~= nil)
  if record then
    local name = NS.Systems.Housing:GetDisplay(record)
    local _, n = self:GetListRecord(record.itemID, order.id, self.npcID)
    local item = order.goods[tonumber(record.itemID)]
    if item and item.costs == nil then item.costs = ItemCosts(item.index) or false end
    frame.costs = item and item.costs
    local unit = frame.costs and FormatCosts(frame.costs) or NS.Systems.Cost:Format(record)
    local status = ownership[record] and L("Collected") or L("Not collected")
    frame.name:SetText(name)
    frame.favorite:SetRecord(record)
    local dye = NS.Systems.Housing:GetDyeableLabel(record)
    frame.meta:SetText((unit and (unit .. "  -  ") or "") .. status .. (dye and ("  -  " .. dye) or ""))
    frame.save:SetText(n > 0 and L("Update") or L("Add"))
    if frame.draftKey ~= record or frame.savedQuantity ~= n then
      frame.draftKey, frame.savedQuantity = record, n
      frame.quantity:SetText(tostring(math.max(n, 1)))
    end
    for _, button in ipairs(frame.steps) do button:SetEnabled(not running) end
    frame.quantity:SetShown(not running)
    frame.locked:SetShown(running)
    frame.locked:SetText(tostring(n))
    UpdateDraft(frame)
  end
  frame.summary:SetText(F("%d items at this vendor", order.total))
  frame.total:SetText(order.total > 0 and FormatCosts(order.totals) or L("No list items here"))
  if order.skipped > 0 then
    frame.summary:SetText(F("%d unsupported item(s) will be skipped.", order.skipped))
    if order.total == 0 then frame.total:SetText(L("Skipped")) end
  end
  frame.review:SetEnabled(running or #order.records > 0)
  Controls:SetButtonSelected(frame.review, running or #order.records > 0)
  if running then
    local bought, total = Queue:GetProgress()
    frame.review:SetText(F("Stop %d / %d", bought, total))
  else
    frame.review:SetText(L("Review order"))
  end
  self:RenderPanel()
end

NS.Systems.ItemResolver:Subscribe(VendorAssistant, function(self, itemID, name)
  if not name or not self.frame or not self.frame:IsShown() then return end
  for _, slot in ipairs(self.frame.slots) do
    if slot.record and tonumber(slot.record.itemID) == itemID then
      local icon = NS.Systems.ItemResolver:GetIcon(itemID)
      if icon and icon ~= QUESTION_MARK_ICON and tonumber(icon) ~= 134400 then slot.icon:SetTexture(icon) end
    end
  end
end)

NS.OnMessage("HOMEDECOR_SHOPPING_BUY_UPDATED", function()
  if VendorAssistant.frame and VendorAssistant.frame:IsShown() then VendorAssistant:Refresh() end
  if NS.UI and NS.UI.TrackerPanel then NS.UI.TrackerPanel:Refresh(false) end
end)

NS.OnMessage("HOMEDECOR_LISTS_UPDATED", function()
  if VendorAssistant.frame and VendorAssistant.frame:IsShown() then VendorAssistant:Refresh() end
end)

function VendorAssistant:ShowForCurrentVendor()
  if NS.Systems.Settings and not NS.Systems.Settings:Get("vendorAssistant") then
    self:Hide()
    return
  end
  local npcID = CurrentNPCID()
  local records = RecordsForMerchant(npcID)
  if not records or #records == 0 then
    self:Hide()
    return
  end
  if not _G.MerchantFrame then return end
  self:Create()
  if not self.records or self.npcID ~= npcID then
    self.page, self.selected = 1, nil
  end
  self.order = nil
  self.records = records
  self.npcID = npcID
  self:SetOpen(self.open)
end

function VendorAssistant:Hide()
  self.listCache = nil
  self.open = false
  self.npcID = nil
  self.order = nil
  self.selected = nil
  self.records = nil
  if self.tab then self.tab:Hide() end
  if self.frame then
    self.frame.draftKey = nil
    self.frame.panel:Hide()
    self.frame:Hide()
  end
end

local events = CreateFrame("Frame")
events:RegisterEvent("MERCHANT_SHOW")
events:RegisterEvent("MERCHANT_UPDATE")
events:RegisterEvent("MERCHANT_CLOSED")
local queued = false
local generation = 0
local merchantOpen = false
events:SetScript("OnEvent", function(_, event)
  if event == "MERCHANT_CLOSED" then
    merchantOpen = false
    generation = generation + 1
    queued = false
    VendorAssistant:Hide()
  else
    if event == "MERCHANT_SHOW" then
      generation = generation + 1
      queued = false
      merchantOpen = true
      VendorAssistant:Hide()
    end
    if not merchantOpen then return end
    VendorAssistant.order = nil
    if queued then return end
    queued = true
    local token = generation
    local function show()
      if token ~= generation or not merchantOpen then return end
      queued = false
      VendorAssistant:ShowForCurrentVendor()
    end
    if _G.C_Timer and _G.C_Timer.After then
      _G.C_Timer.After(0.1, show)
    else
      show()
    end
  end
end)
