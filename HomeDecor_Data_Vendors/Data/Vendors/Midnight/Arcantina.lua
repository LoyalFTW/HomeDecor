local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Vendors = NS.Data.Vendors or {}

NS.Data.Vendors["Midnight"] = NS.Data.Vendors["Midnight"] or {}

NS.Data.Vendors["Midnight"]["Arcantina"] = {
  {
    source={
      id=252873,
      type="vendor",
      faction="Neutral",
      zone="Arcantina",
      worldmap="2541:4194:4978"
    },
    items={
      {decorID=9248, source={type="vendor", itemID=253174, currency="150", currencytype=3316}, requirements={quest={id=92327}}, colors={"Dark Brown"}, budgetCost=1, size="Tiny"},
      {decorID=9249, source={type="vendor", itemID=253175, currency="250", currencytype=3316}, requirements={quest={id=92323}}, colors={"Crimson","Dark Brown","Olive"}, budgetCost=1, size="Small"},
      {decorID=9250, source={type="vendor", itemID=253176, currency="150", currencytype=3316}, requirements={quest={id=92322}}, colors={"Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=9251, source={type="vendor", itemID=253177, currency="250", currencytype=3316}, requirements={quest={id=92324}}, colors={"Dark Brown","Light Purple","Purple"}, budgetCost=1, size="Medium"},
      {decorID=9252, source={type="vendor", itemID=253178, currency="150", currencytype=3316}, requirements={quest={id=92320}}, colors={"Dark Gray","Gray","Purple"}, budgetCost=1, size="Small"},
      {decorID=9253, source={type="vendor", itemID=253179, currency="250", currencytype=3316}, requirements={quest={id=92326}}, colors={"Dark Gray"}, budgetCost=1, size="Large"},
      {decorID=9439, source={type="vendor", itemID=253542, currency="150", currencytype=3316}, requirements={quest={id=92319}}, colors={"Dark Brown","Dark Gray","Gray"}, budgetCost=1, size="Medium"},
      {decorID=9440, source={type="vendor", itemID=253543, currency="150", currencytype=3316}, requirements={quest={id=92327}}, colors={"Dark Brown","Dark Gray"}, budgetCost=1, size="Medium"},
      {decorID=9441, source={type="vendor", itemID=253544, currency="150", currencytype=3316}, requirements={quest={id=92325}}, colors={"Dark Brown"}, budgetCost=1, size="Tiny"},
      {decorID=9475, source={type="vendor", itemID=253598, currency="500", currencytype=3316}, requirements={quest={id=92321}}, colors={"Navy Blue","Purple"}, budgetCost=1, size="Medium"},
      {decorID=9624, source={type="vendor", itemID=253700, currency="250", currencytype=3316}, requirements={quest={id=92326}}, colors={"Dark Brown","Tan"}, budgetCost=3, size="Medium"},
      {decorID=20679, source={type="vendor", itemID=269316, currency="100000", currencytype="money"}, dyeable=true, colors={"Dark Brown","Dark Purple","Gray"}, budgetCost=5, size="Medium"},
--       {decorID=26201, source={type="vendor", itemID=278044, currency="150", currencytype=3316}, budgetCost=3, size="Medium"}, -- HIDDENCATALOG
      {decorID=26651, source={type="vendor", name="Morta Gage", zone="Arcantina", faction="Neutral", worldmap="2541:4190:4980", itemID=278694, currency="250", currencytype=3316}, requirements={quest={id=95779}}, budgetCost=5, size="Large", expansion="Mists of Pandaria", verified=true},
      {decorID=26202, source={type="vendor", name="Morta Gage", zone="Arcantina", faction="Neutral", worldmap="2541:4190:4980", itemID=278038, currency="150", currencytype=3316}, requirements={quest={id=95780}}, budgetCost=1, size="Tiny", expansion="The War Within", verified=true},
    }
  },

}
