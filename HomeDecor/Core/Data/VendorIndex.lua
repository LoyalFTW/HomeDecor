local _, NS = ...

local VendorIndex = { byNPC = {}, byItem = {} }
NS.Systems.VendorIndex = VendorIndex

-- Phased copies of the same vendor that use their own NPC ID.
local phasedVendorIDs = {
  [88223] = 78564,   -- Sergeant Crowler
  [115736] = 97140,  -- First Arcanist Thalyssra
  [135447] = 106902, -- Ransa Greyfeather
  [152331] = 49877,  -- Captain Lancy Revshon
  [256046] = 97140,  -- First Arcanist Thalyssra
  [267178] = 252916, -- Hesta Forlath
}

function VendorIndex:GetCanonicalID(npcID)
  npcID = tonumber(npcID)
  return npcID and (phasedVendorIDs[npcID] or npcID)
end

function VendorIndex:Rebuild()
  local catalog = NS.Systems.Catalog
  if self.revision == catalog.revision then return end
  self.revision = catalog.revision
  wipe(self.byNPC)
  wipe(self.byItem)
  local records = catalog.ordered
  for index = 1, #records do
    local record = records[index]
    local npcID = record.sourceType == "vendor" and tonumber(record.sourceID)
    if npcID then
      local vendorRecords = self.byNPC[npcID]
      if not vendorRecords then
        vendorRecords = {}
        self.byNPC[npcID] = vendorRecords
      end
      vendorRecords[#vendorRecords + 1] = record
    end
    if record.sourceType == "vendor" then
      local itemID = tonumber(record.itemID)
      if itemID then
        local itemRecords = self.byItem[itemID]
        if not itemRecords then
          self.byItem[itemID] = record
        elseif itemRecords[1] then
          itemRecords[#itemRecords + 1] = record
        else
          self.byItem[itemID] = { itemRecords, record }
        end
      end
    end
  end
end

function VendorIndex:Get(npcID)
  return self.byNPC[tonumber(npcID)]
end

function VendorIndex:GetByItem(itemID)
  local records = self.byItem[tonumber(itemID)]
  if records then return records[1] and records or { records } end
end
