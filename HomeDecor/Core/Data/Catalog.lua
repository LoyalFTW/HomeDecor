local _, NS = ...

local Catalog = {
  byID = {},
  ordered = {},
  byIdentity = {},
  revision = 0,
}
NS.Systems.Catalog = Catalog

local function DistinctSource(left, right)
  local fields = { "sourceType", "sourceID", "sourceName", "vendorName", "zone", "worldmap" }
  if left.sourceType == "vendor" and right.sourceType == "vendor" and
    type(left.sourceFaction) == "string" and type(right.sourceFaction) == "string" and
    left.sourceFaction:lower() ~= right.sourceFaction:lower() then return true end
  for index = 1, #fields do
    local field = fields[index]
    if left[field] ~= nil and right[field] ~= nil and tostring(left[field]) ~= tostring(right[field]) then return true end
  end
  return false
end

local function RecordKey(record)
  local id = tonumber(record.decorID) or tonumber(record.itemID) or tonumber(record.id)
  if not id then return nil end
  return table.concat({ tostring(id), tostring(record.sourceType or ""), tostring(record.sourceID or "") }, ":")
end

local function IdentityKey(record)
  local decorID = tonumber(record and record.decorID)
  if decorID then return "d:" .. tostring(decorID) end
  local itemID = tonumber(record and record.itemID)
  if itemID then return "i:" .. tostring(itemID) end
end

function Catalog:Reset()
  wipe(self.byID)
  wipe(self.ordered)
  wipe(self.byIdentity)
  self.revision = self.revision + 1
end

function Catalog:Add(source)
  if type(source) ~= "table" then return nil end
  local key = RecordKey(source)
  if not key then return nil end
  local record = {}
  for field, value in pairs(source) do record[field] = value end
  local current = self.byID[key]
  if current then
    if DistinctSource(current, record) then
      current.alternateSources = current.alternateSources or {}
      local unique = true
      for index = 1, #current.alternateSources do
        if not DistinctSource(current.alternateSources[index], record) then unique = false break end
      end
      if unique then current.alternateSources[#current.alternateSources + 1] = record end
    end
    for field, value in pairs(record) do
      if current[field] == nil and value ~= nil then current[field] = value end
    end
    return current
  end
  self.byID[key] = record
  record.storageKey = key
  record.favoriteKey = record.itemID and ("item:" .. tostring(record.itemID)) or record.decorID and ("decor:" .. tostring(record.decorID)) or nil
  self.ordered[#self.ordered + 1] = record
  self.revision = self.revision + 1
  return record
end

function Catalog:Count()
  return #self.ordered
end

function Catalog:Finalize()
  wipe(self.byIdentity)
  for index = 1, #self.ordered do
    local record = self.ordered[index]
    local key = IdentityKey(record)
    if key then
      local matches = self.byIdentity[key]
      if not matches then
        self.byIdentity[key] = record
      elseif matches[1] then
        matches[#matches + 1] = record
      else
        self.byIdentity[key] = { matches, record }
      end
    end
  end
  self:Sort(NS.Systems.QueryState and NS.Systems.QueryState:GetSort() or "name")
end

function Catalog:GetMatches(record)
  local key = IdentityKey(record)
  local matches = key and self.byIdentity[key]
  if matches then return matches[1] and matches or { matches } end
  return record and { record } or {}
end

function Catalog:Sort(mode)
  local sizeOrder = { Tiny = 1, Small = 2, Medium = 3, Large = 4, Huge = 5 }
  local field = (mode == "category" or mode == "category_desc") and "category"
    or (mode == "subcategory" or mode == "subcategory_desc") and "subcategory"
    or (mode == "source" or mode == "source_desc") and "source"
    or (mode == "budget" or mode == "size") and mode
    or "name"
  local descending = mode == "name_desc" or mode == "category_desc" or mode == "subcategory_desc" or mode == "source_desc"
  local names = {}
  local values = field == "name" and names or {}
  local function Name(record)
    local resolved = NS.Systems.Housing and NS.Systems.Housing:GetSearchName(record) or ""
    if resolved ~= "" then return resolved end
    return tostring(record.title or record.searchText or record.decorID or record.itemID or ""):lower()
  end
  for index = 1, #self.ordered do
    local record = self.ordered[index]
    if field == "category" or field == "subcategory" then
      local category, subcategory
      if NS.Systems.Housing then category, subcategory = NS.Systems.Housing:GetCategoryNames(record) end
      local label = field == "category" and category or subcategory
      values[record] = tostring(label or subcategory or record.subcategory or ""):lower()
    elseif field == "source" then
      values[record] = (tostring(record.sourceType or "") .. "\031" .. tostring(record.sourceName or record.vendorName or "") .. "\031" .. tostring(record.zone or "")):lower()
    elseif field == "budget" then
      values[record] = tonumber(record.budgetCost) or math.huge
    elseif field == "size" then
      values[record] = sizeOrder[record.size] or math.huge
    end
    names[record] = Name(record)
  end
  table.sort(self.ordered, function(a, b)
    local leftValue, rightValue = values[a], values[b]
    if leftValue ~= rightValue then
      if descending then return leftValue > rightValue end
      return leftValue < rightValue
    end
    local leftName, rightName = names[a], names[b]
    if leftName ~= rightName then return leftName < rightName end
    return (tonumber(a.decorID or a.itemID or a.id) or 0) < (tonumber(b.decorID or b.itemID or b.id) or 0)
  end)
  self.revision = self.revision + 1
end
