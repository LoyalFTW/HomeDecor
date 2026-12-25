local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Events = NS.Data.Events or {}

NS.Data.Events["BattleForAzeroth"] = NS.Data.Events["BattleForAzeroth"] or {}
NS.Data.Events["BattleForAzeroth"]["Zandalar"] = {
    {decorID=26872, source={type="event", itemID=281596, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Large", expansion="Battle for Azeroth", verified=true},
    {decorID=31739, source={type="event", itemID=287983, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=1, size="Small", expansion="Battle for Azeroth", verified=true},
    {decorID=31936, source={type="event", itemID=287917, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=5, size="Large", expansion="Battle for Azeroth", verified=true},
    {decorID=31937, source={type="event", itemID=287915, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=5, size="Large", expansion="Battle for Azeroth", verified=true},
    {decorID=31938, source={type="event", itemID=287913, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=5, size="Large", expansion="Battle for Azeroth", verified=true},
    {decorID=31939, source={type="event", itemID=287862, name="Talebound", zone="Talebound", currency="200", currencytype=3361}, budgetCost=3, size="Medium", expansion="Battle for Azeroth", verified=true},
    {decorID=31940, source={type="event", itemID=287910, name="Talebound", zone="Talebound", currency="300", currencytype=3361}, budgetCost=5, size="Large", expansion="Battle for Azeroth", verified=true},
    {decorID=31941, source={type="event", itemID=287908, name="Talebound", zone="Talebound", currency="300", currencytype=3361}, budgetCost=5, size="Large", expansion="Battle for Azeroth", verified=true},
    {decorID=31942, source={type="event", itemID=287906, name="Talebound", zone="Talebound", currency="800", currencytype=3361}, budgetCost=5, size="Large", expansion="Battle for Azeroth", verified=true},
    {decorID=31945, source={type="event", itemID=287900, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Medium", expansion="Battle for Azeroth", verified=true},
    {decorID=32033, source={type="event", itemID=287981, name="Talebound", zone="Talebound", currency="200", currencytype=3361}, budgetCost=1, size="Tiny", expansion="Battle for Azeroth", verified=true},
}

NS.Data.Events["Midnight"] = NS.Data.Events["Midnight"] or {}
NS.Data.Events["Midnight"]["QuelThalas"] = {
    {decorID=29999, source={type="event", zone="D&D x WoW Collab", itemID=285216, name="D&D x WoW Collab"}, budgetCost=3, size="Small"},
    {decorID=15229, source={type="event", zone="Fanta x Warcraft collab", itemID=263383, name="Fanta x Warcraft collab"}, dyeable=true, colors={"Copper","Dark Brown","Dark Gray"}, budgetCost=1, size="Tiny"},
    {decorID=15550, source={type="event", zone="Fanta x Warcraft collab", itemID=264278, name="Fanta x Warcraft collab"}, dyeable=true, colors={"Dark Brown","Dark Gray","Gray"}, budgetCost=3, size="Medium"},
    {decorID=15551, source={type="event", zone="Fanta x Warcraft collab", itemID=264279, name="Fanta x Warcraft collab"}, dyeable=true, colors={"Blue","Cyan","Teal"}, budgetCost=1, size="Tiny"},
    {decorID=15552, source={type="event", zone="Fanta x Warcraft collab", itemID=264280, name="Fanta x Warcraft collab"}, dyeable=true, colors={"Brown","Dark Brown","Dark Gray"}, budgetCost=1, size="Tiny"},
    {decorID=15668, source={type="event", zone="Zillow & Warcraft collab", itemID=264396, name="Zillow & Warcraft collab"}, dyeable=true, colors={"Gray","Royal Blue","Silver"}, budgetCost=1, size="Small"},
    {decorID=15669, source={type="event", zone="Zillow & Warcraft collab", itemID=264397, name="Zillow & Warcraft collab"}, dyeable=true, colors={"Dark Brown","Navy Blue","Tan"}, budgetCost=1, size="Small"},
    {decorID=15254, source={type="event", itemID=263490, name="Talebound", zone="Talebound", currency="800", currencytype=3361}, budgetCost=5, size="Medium", verified=true},
    {decorID=15294, source={type="event", itemID=263884, name="Talebound", zone="Talebound", currency="1000", currencytype=3361}, budgetCost=1, size="Medium", verified=true},
    {decorID=15295, source={type="event", itemID=263885, name="Talebound", zone="Talebound", currency="800", currencytype=3361}, budgetCost=5, size="Medium", verified=true},
    {decorID=15296, source={type="event", itemID=263886, name="Talebound", zone="Talebound", currency="800", currencytype=3361}, budgetCost=5, size="Medium", verified=true},
    {decorID=20937, source={type="event", itemID=269576, name="Talebound", zone="Talebound", currency="800", currencytype=3361}, budgetCost=5, size="Medium", verified=true},
    {decorID=21103, source={type="event", itemID=269638, name="Talebound", zone="Talebound", currency="800", currencytype=3361}, budgetCost=5, size="Medium", verified=true},
    {decorID=31617, source={type="event", itemID=288769, name="Greatfeather Pepe", zone="Ironforge / Orgrimmar"}, note="Feast of Winter Veil", budgetCost=1, size="Small", verified=true},
    {decorID=32490, source={type="event", itemID=288740, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Medium", verified=true},
    {decorID=32491, source={type="event", itemID=288745, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Medium", verified=true},
    {decorID=32492, source={type="event", itemID=288747, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Medium", verified=true},
    {decorID=32493, source={type="event", itemID=288749, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Medium", verified=true},
    {decorID=32494, source={type="event", itemID=288751, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Medium", verified=true},
}

NS.Data.Events["Shadowlands"] = NS.Data.Events["Shadowlands"] or {}
NS.Data.Events["Shadowlands"]["TheShadowlands"] = {
    {decorID=21878, source={type="event", itemID=272134, name="Talebound", zone="Talebound", currency="200", currencytype=3361}, colors={"Amber","Dark Gray","Red"}, budgetCost=3, size="Medium", verified=true},
    {decorID=31943, source={type="event", itemID=287904, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=5, size="Large", verified=true},
    {decorID=31944, source={type="event", itemID=287902, name="Talebound", zone="Talebound", currency="200", currencytype=3361}, budgetCost=3, size="Medium", verified=true},
}

NS.Data.Events["TheWarWithin"] = NS.Data.Events["TheWarWithin"] or {}
NS.Data.Events["TheWarWithin"]["KhazAlgar"] = {
    {decorID=32489, source={type="event", itemID=288733, name="Talebound", zone="Talebound", currency="500", currencytype=3361}, budgetCost=3, size="Medium", expansion="The War Within", verified=true},
}

