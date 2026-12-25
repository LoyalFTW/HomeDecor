local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Vendors = NS.Data.Vendors or {}

NS.Data.Vendors["Midnight"] = NS.Data.Vendors["Midnight"] or {}

NS.Data.Vendors["Midnight"]["Vaults of Atal'Utek"] = {
  {
    source={
      id=262880,
      type="vendor",
      faction="Neutral",
      zone="Vaults of Atal'Utek",
      worldmap=""
    },
    items={
--       {decorID=17799, source={type="vendor", itemID=266169, currency="750", currencytype=3448}, budgetCost=3, size="Huge"}, -- HIDDENCATALOG
--       {decorID=18901, source={type="vendor", itemID=267378, currency="500", currencytype=3448}, budgetCost=1, size="Small"}, -- HIDDENCATALOG
--       {decorID=21102, source={type="vendor", itemID=269637, currency="750", currencytype=3448}, budgetCost=3, size="Huge"}, -- HIDDENCATALOG
--       {decorID=21653, source={type="vendor", itemID=271358, currency="750", currencytype=3448}, budgetCost=1, size="Medium"}, -- HIDDENCATALOG
--       {decorID=21720, source={type="vendor", itemID=271604, currency="500", currencytype=3448}, budgetCost=1, size="Small"}, -- HIDDENCATALOG
--       {decorID=21832, source={type="vendor", itemID=271850, currency="500", currencytype=3448}, budgetCost=1, size="Large"}, -- HIDDENCATALOG
--       {decorID=21953, source={type="vendor", itemID=272362, currency="750", currencytype=3448}, budgetCost=1, size="Huge"}, -- HIDDENCATALOG
--       {decorID=23871, source={type="vendor", itemID=275628, currency="750", currencytype=3448}, budgetCost=3, size="Medium"}, -- HIDDENCATALOG
--       {decorID=23881, source={type="vendor", itemID=275578, currency="500", currencytype=3448}, budgetCost=1, size="Large"}, -- HIDDENCATALOG
--       {decorID=24512, source={type="vendor", itemID=279917, currency="1500", currencytype=3448}, budgetCost=3, size="Huge"}, -- HIDDENCATALOG
--       {decorID=24519, source={type="vendor", itemID=279919, currency="1500", currencytype=3448}, budgetCost=3, size="Huge"}, -- HIDDENCATALOG
--       {decorID=25292, source={type="vendor", itemID=279922, currency="2500", currencytype=3448}, budgetCost=5, size="Huge"}, -- HIDDENCATALOG
    }
  },

  {
    source={
      id=272751,
      type="vendor",
      faction="Neutral",
      zone="Vaults of Atal'Utek",
      worldmap="2509:5124:6239"
    },
    items={
      {decorID=1140, source={type="vendor", itemID=253455, currency="500", currencytype=3448}, colors={"Dark Brown","Dark Gray","Forest Green"}, budgetCost=1, size="Large"},
      {decorID=1150, source={type="vendor", itemID=253473, currency="750", currencytype=3448}, colors={"Black","Dark Gray"}, budgetCost=3, size="Large"},
      {decorID=25137, source={type="vendor", itemID=281573, currency="500", currencytype=3448}, budgetCost=1, size="Large"},
      {decorID=25138, source={type="vendor", itemID=281577, currency="500", currencytype=3448}, budgetCost=1, size="Small"},
      {decorID=26204, source={type="vendor", itemID=281620, currency="1500", currencytype=3448}, budgetCost=3, size="Medium"},
      {decorID=17799, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=266169, currency="750", currencytype=3448}, budgetCost=3, size="Huge", verified=true},
      {decorID=18901, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=267378, currency="500", currencytype=3448}, budgetCost=1, size="Small", verified=true},
      {decorID=21102, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=269637, currency="750", currencytype=3448}, budgetCost=3, size="Huge", verified=true},
      {decorID=21653, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=271358, currency="750", currencytype=3448}, budgetCost=1, size="Medium", verified=true},
      {decorID=21720, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=271604, currency="500", currencytype=3448}, budgetCost=1, size="Small", verified=true},
      {decorID=21832, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=271850, currency="500", currencytype=3448}, budgetCost=1, size="Large", verified=true},
      {decorID=21953, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=272362, currency="750", currencytype=3448}, budgetCost=1, size="Huge", verified=true},
      {decorID=23871, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=275628, currency="750", currencytype=3448}, budgetCost=3, size="Medium", verified=true},
      {decorID=23881, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=275578, currency="500", currencytype=3448}, budgetCost=1, size="Large", verified=true},
      {decorID=24512, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=279917, currency="1500", currencytype=3448}, budgetCost=3, size="Huge", verified=true},
      {decorID=24519, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=279919, currency="1500", currencytype=3448}, budgetCost=3, size="Huge", verified=true},
      {decorID=25139, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=280764, currency="750", currencytype=3448}, budgetCost=3, size="Medium", verified=true},
      {decorID=25292, source={type="vendor", name="Skull of Er'inye", zone="Vaults of Atal'Utek", faction="Neutral", worldmap="2509:5100:6240", itemID=279922, currency="2500", currencytype=3448}, budgetCost=5, size="Huge", verified=true},
    }
  },

}
