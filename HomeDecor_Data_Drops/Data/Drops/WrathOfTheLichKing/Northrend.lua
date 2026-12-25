local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Drops = NS.Data.Drops or {}

NS.Data.Drops["WrathOfTheLichKing"] = NS.Data.Drops["WrathOfTheLichKing"] or {}

NS.Data.Drops["WrathOfTheLichKing"]["Northrend"] = {
	{decorID=18483, source={ type="drop", zone="Northrend", itemID=267007, npc="Scourgelord Tyrannus", bossencounter=610, worldmap="184:5000:5000" }, colors={"Dark Gray","Dark Purple","Royal Blue"}, budgetCost=5, size="Huge"},
    {decorID=28316, source={type="encounter", itemID=285096, name="Keristrasza", zone="The Nexus"}, budgetCost=3, size="Medium", expansion="Wrath of the Lich King", verified=true},
}
