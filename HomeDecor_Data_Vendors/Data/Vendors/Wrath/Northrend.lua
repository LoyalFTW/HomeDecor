local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Quests = NS.Data.Quests or {}
NS.Data.Quests["Wrath"] = NS.Data.Quests["Wrath"] or {}
NS.Data.Quests["Wrath"]["Northrend"] = {
  {decorID=11872, source={type="quest", itemID=258145, questID=13115, name="Cheese for Glowergold", zone="Dalaran", faction="Horde"}, requirements={quest={id=13115}}, colors={"Brown","Dark Brown","Tan"}, budgetCost=1, size="Small", verified=true},
  {decorID=11872, source={type="quest", itemID=258145, questID=13103, name="Cheese for Glowergold", zone="Dalaran", faction="Alliance"}, requirements={quest={id=13103}}, colors={"Brown","Dark Brown","Tan"}, budgetCost=1, size="Small", verified=true},
}

NS.Data.Vendors = NS.Data.Vendors or {}

NS.Data.Vendors["Wrath"] = NS.Data.Vendors["Wrath"] or {}

NS.Data.Vendors["Wrath"]["Northrend"] = {
  {
    source={
      id=25206,
      type="vendor",
      faction="Neutral",
      zone="Borean Tundra",
      worldmap="114:4304:1381"
    },
    items={
      {decorID=11906, source={type="vendor", itemID=258220, currency="750000", currencytype="money"}, requirements={quest={id=11566}}, colors={"Copper","Dark Brown"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=27391,
      type="vendor",
      faction="Alliance",
      zone="Grizzly Hills",
      worldmap="116:3240:5980"
    },
    items={
      {decorID=4448, source={type="vendor", itemID=248622, currency="5000000", currencytype="money"}, requirements={quest={id=12227}}, colors={"Dark Brown","Dark Gray"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=28038,
      type="vendor",
      faction="Neutral",
      zone="Nesingwary Base Camp",
      worldmap="119:2680:5920"
    },
    items={
      {decorID=4839, source={type="vendor", itemID=248807, currency="5000000", currencytype="money"}, requirements={achievement={id=938}}, colors={"Dark Gray","Tan"}, budgetCost=3, size="Medium"},
    }
  },
  {
    source={
      id=98690,
      type="vendor",
      faction="Neutral",
      zone="Dalaran",
      worldmap="125:5100:4760"
    },
    items={
      {decorID=31686, source={type="vendor", name="Auzin", zone="Dalaran", faction="Neutral", worldmap="125:5100:4760", itemID=287667, currency="60", currencytype=1166}, note="Wrath Timewalking", budgetCost=3, size="Medium", expansion="Wrath of the Lich King", verified=true},
      {decorID=31689, source={type="vendor", name="Auzin", zone="Dalaran", faction="Neutral", worldmap="125:5100:4760", itemID=287669, currency="60", currencytype=1166}, note="Wrath Timewalking", budgetCost=5, size="Large", expansion="Wrath of the Lich King", verified=true},
      {decorID=31692, source={type="vendor", name="Auzin", zone="Dalaran", faction="Neutral", worldmap="125:5100:4760", itemID=287656, currency="60", currencytype=1166}, note="Wrath Timewalking", budgetCost=5, size="Large", expansion="Wrath of the Lich King", verified=true},
      {decorID=31718, source={type="vendor", name="Auzin", zone="Dalaran", faction="Neutral", worldmap="125:5100:4760", itemID=287681, currency="150", currencytype=1166}, note="Wrath Timewalking", budgetCost=5, size="Huge", expansion="Wrath of the Lich King", verified=true},
    }
  },
}
