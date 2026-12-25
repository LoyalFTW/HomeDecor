local ADDON, NS = ...

local registry = _G.HomeDecorDataBundles or {}
_G.HomeDecorDataBundles = registry

registry[ADDON] = {
  Achievements = NS.Data and NS.Data.Achievements,
  Quests = NS.Data and NS.Data.Quests,
  Vendors = NS.Data and NS.Data.Vendors,
}
