local _, NS = ...

local Badges = {}
NS.UI.DecorBadges = Badges

local Settings = NS.Systems.Settings
local states = setmetatable({}, { __mode = "k" })
local hooks = setmetatable({}, { __mode = "k" })
local bagLayers = {}
local textures = {
  cottage = "Interface\\AddOns\\HomeDecor\\Media\\UI\\DecorBadgeCottage",
  silver = "Interface\\AddOns\\HomeDecor\\Media\\UI\\DecorBadgeSilver",
  outline = "Interface\\AddOns\\HomeDecor\\Media\\UI\\DecorBadgeOutline",
}
Badges.DefaultTexture = textures.cottage

Badges.Styles = {
  { label = "Gold Cottage", value = "cottage" },
  { label = "Silver Cottage", value = "silver" },
  { label = "Gold Outline", value = "outline" },
}

local function Render(texture, anchor)
  local style = Settings:GetValue("decorBadgeStyle", "cottage")
  local scale = tonumber(Settings:GetValue("decorBadgeSize", 1)) or 1
  local size = math.min(16, anchor:GetWidth() * 0.7) * math.max(0.6, math.min(1.4, scale))
  local left = Settings:GetValue("decorBadgeSide", "right") == "left"
  local corner = left and "TOPLEFT" or "TOPRIGHT"
  texture:SetTexture(textures[style] or Badges.DefaultTexture)
  texture:SetSize(size, size)
  texture:ClearAllPoints()
  texture:SetPoint(corner, anchor, corner, left and -1 or 1, 1)
  texture:Show()
end

local function IsDecor(item)
  return item and C_Item.IsDecorItem and C_Item.IsDecorItem(item) == true
end

local function ShouldBadge(item)
  if not item then return false end
  if Settings:GetValue("decorBadgeLumber", false) then
    local itemID = type(item) == "number" and item or tonumber(item:match("item:(%d+)"))
    if NS.Systems.GatherTracker:IsHousingLumber(itemID) then return true end
  end
  return Settings:GetValue("decorBadges", true) and IsDecor(item)
end

local function Paint(frame, item, anchor, layer)
  if not frame then return end
  if issecretvalue and issecretvalue(item) then item = nil end
  local state = states[frame]
  if not state then
    if not item then return end
    state = {}
    states[frame] = state
  end
  state.item = item
  state.anchor = anchor
  state.layer = layer
  if ShouldBadge(item) then
    if not state.texture then
      state.texture = (layer or frame):CreateTexture(nil, "OVERLAY", nil, 7)
    end
    Render(state.texture, anchor or frame)
  elseif state.texture then
    state.texture:Hide()
  end
end

function Badges:Refresh()
  for frame, state in pairs(states) do
    Paint(frame, state.item, state.anchor, state.layer)
  end
end

function Badges:Preview(frame, texture)
  Render(texture, frame)
  texture:SetShown(Settings:GetValue("decorBadges", true) or Settings:GetValue("decorBadgeLumber", false))
end

local function Hook(target, method, callback)
  if not target or type(target[method]) ~= "function" then return end
  local methods = hooks[target]
  if not methods then
    methods = {}
    hooks[target] = methods
  end
  if methods[method] then return end
  hooksecurefunc(target, method, callback)
  methods[method] = true
end

local function UpdateBag(container)
  if not container or not container:IsShown() or not container.Items then return end
  local layer = bagLayers[container]
  if not layer then
    layer = CreateFrame("Frame", nil, container)
    layer:EnableMouse(false)
    layer:SetAllPoints(container)
    bagLayers[container] = layer
  end
  layer:SetFrameLevel(container:GetFrameLevel() + 5)
  for _, button in ipairs(container.Items) do
    local itemID
    if button:IsShown() then
      itemID = C_Container.GetContainerItemID(button:GetBagID(), button:GetID())
    end
    Paint(button, itemID, nil, layer)
  end
end

local refreshPending = false
local function QueueBags()
  if refreshPending then return end
  refreshPending = true
  C_Timer.After(0, function()
    refreshPending = false
    UpdateBag(_G.ContainerFrameCombinedBags)
    local parent = _G.ContainerFrameContainer
    if parent and parent.ContainerFrames then
      for _, container in ipairs(parent.ContainerFrames) do UpdateBag(container) end
    end
  end)
end

local function UpdateBank(panel)
  for button in panel:EnumerateValidItems() do
    local info = button.itemInfo
    Paint(button, info and info.itemID)
  end
end

local function PaintAuctionCell(cell)
  local itemKey = cell.rowData and cell.rowData.itemKey
  Paint(cell, not cell.pendingItemID and itemKey and itemKey.itemID or nil, cell.Icon)
end

local function ClearAuctionCell(cell)
  Paint(cell)
end

local function UpdateMerchant()
  local merchant = _G.MerchantFrame
  local perPage = _G.MERCHANT_ITEMS_PER_PAGE
  local itemCount = merchant.selectedTab == 1 and GetMerchantNumItems() or 0
  for slot = 1, perPage do
    local index = (merchant.page - 1) * perPage + slot
    local link = index <= itemCount and GetMerchantItemLink(index) or nil
    Paint(_G["MerchantItem" .. slot .. "ItemButton"], link)
  end
end

local function Install()
  QueueBags()
  Hook(_G.BankPanelItemButtonMixin, "Refresh", function(button)
    Paint(button, button.itemInfo and button.itemInfo.itemID)
  end)
  local bank = _G.BankFrame and _G.BankFrame.BankPanel
  Hook(bank, "RefreshAllItemsForSelectedTab", UpdateBank)
  for _, name in ipairs({ "AuctionHouseTableCellItemDisplayMixin", "AuctionHouseTableCellAuctionsItemDisplayMixin" }) do
    Hook(_G[name], "TryUpdateDisplay", PaintAuctionCell)
    Hook(_G[name], "ClearDisplay", ClearAuctionCell)
  end
  if not Badges.itemTextureHook and _G.SetItemButtonTexture then
    hooksecurefunc("SetItemButtonTexture", function(button, texture)
      if button and button.containerFrame then return end
      local parent = button and button.GetParent and button:GetParent()
      if parent and parent.ItemButton == button and parent.GetItemSource and parent.GetItemLink then
        Paint(button, texture and parent:GetItemLink() or nil)
      end
    end)
    Badges.itemTextureHook = true
  end
  if not Badges.merchantHook and _G.MerchantFrame_Update then
    hooksecurefunc("MerchantFrame_Update", UpdateMerchant)
    Badges.merchantHook = true
  end
end

NS.SafeRegisterEvent(Badges, "PLAYER_LOGIN", Install)
for _, event in ipairs({ "BAG_OPEN", "BAG_CLOSED", "BAG_CONTAINER_UPDATE", "BAG_UPDATE_DELAYED" }) do
  NS.SafeRegisterEvent(Badges, event, QueueBags)
end
NS.SafeRegisterEvent(Badges, "ADDON_LOADED", function(name)
  if name == "Blizzard_AuctionHouseUI" or name == "Blizzard_UIPanels_Game" then Install() end
end)
NS.SafeRegisterEvent(Badges, "ITEM_DATA_LOAD_RESULT", function(itemID, success)
  if not success then return end
  for frame, state in pairs(states) do
    if state.item == itemID then Paint(frame, state.item, state.anchor, state.layer) end
  end
end)
