local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Drops = NS.Data.Drops or {}

NS.Data.Drops["Dragonflight"] = NS.Data.Drops["Dragonflight"] or {}

local MOBS = {
  [147261]={name="Erkhart Stormvein",worldmap=""},
  [147332]={name="Kyrakka",worldmap=""}}

NS.Data.Drops["Dragonflight"]["DragonIsles"] = {
    {decorID=11137,  source={ type="drop", zone="DragonIsles", itemID=256354, npcID=189901, npc="Warlord Sargha", worldmap="2081:5000:5000" }, colors={"Amber","Deep Red","Teal"}, budgetCost=3, size="Medium"},
    {decorID=14330,  source={ type="drop", zone="DragonIsles", itemID=260359, npcID=190609, npc="Echo of Doragosa", worldmap="2099:5000:5000" }, colors={"Dark Brown","Dark Gray","Tan"}, budgetCost=5, size="Large"},
	{decorID=11163,  source={ type="drop", zone="DragonIsles", itemID=256428,mobs=MOBS}, colors={"Dark Brown","Dark Gray","Olive"}, budgetCost=5, size="Large"},
--     {decorID=34777, source={type="drop", zone="Keth'rezar", name="Keth'rezar"}, budgetCost=5, size="Large"}, -- HIDDENCATALOG
--     {decorID=34777, source={type="encounter", zone="The Worldcore - Keth'rezar, Oblivion's Grasp", name="The Worldcore - Keth'rezar, Oblivion's Grasp"}, budgetCost=5, size="Large"}, -- HIDDENCATALOG
--     {decorID=34717, source={type="encounter", zone="Uldaman: Legacy of Tyr - Chrono-Lord Deios", name="Uldaman: Legacy of Tyr - Chrono-Lord Deios"}, budgetCost=5, size="Large"}, -- HIDDENCATALOG
}
