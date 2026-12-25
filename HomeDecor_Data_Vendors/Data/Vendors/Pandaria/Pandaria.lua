local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Vendors = NS.Data.Vendors or {}

NS.Data.Vendors["Pandaria"] = NS.Data.Vendors["Pandaria"] or {}

NS.Data.Vendors["Pandaria"]["Pandaria"] = {
  {
    source={
      id=58414,
      type="vendor",
      faction="Neutral",
      zone="The Jade Forest",
      worldmap="371:5670:4438"
    },
    items={
      {decorID=3870, source={type="vendor", itemID=247730, currency="8000000", currencytype="money"}, requirements={reputation={name="Order of the Cloud Serpent", standing="Revered"}}, colors={"Dark Brown","Deep Red","Navy Blue"}, budgetCost=5, size="Huge"},
      {decorID=3872, source={type="vendor", itemID=247732, currency="4000000", currencytype="money"}, requirements={reputation={name="Order of the Cloud Serpent", standing="Honored"}}, colors={"Dark Brown","Deep Red","Red"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=58706,
      type="vendor",
      faction="Neutral",
      zone="Valley of the Four Winds",
      worldmap="376:5320:5180"
    },
    items={
      {decorID=4488, source={type="vendor", itemID=248663, costs={{currency="2400000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={quest={id=30526}}, colors={"Dark Brown","Dark Purple"}, budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=58706,
      type="vendor",
      faction="Neutral",
      zone="Valley of the Four Winds - Halfhill",
      worldmap="376:5320:5160"
    },
    items={
      {decorID=1201, source={type="vendor", itemID=245508, costs={{currency="8000000", currencytype="money"},{currency="10000000", currencytype="money"}}}, requirements={reputation={name="Tina Mudclaw", standing="Good Friend"}}, colors={"Dark Brown","Dark Purple","Light Brown"}, budgetCost=5, size="Large"},
      {decorID=3840, source={type="vendor", itemID=247670, costs={{currency="8000000", currencytype="money"},{currency="10000000", currencytype="money"}}}, requirements={reputation={name="Ella", standing="Good Friend"}}, colors={"Dark Brown","Dark Gray","Deep Red"}, budgetCost=5, size="Large"},
      {decorID=3874, source={type="vendor", itemID=247734, costs={{currency="6400000", currencytype="money"},{currency="8000000", currencytype="money"}}}, requirements={reputation={name="Farmer Fung", standing="Good Friend"}}, colors={"Copper","Dark Brown","Dark Gray"}, budgetCost=5, size="Large"},
      {decorID=3877, source={type="vendor", itemID=247737, costs={{currency="2400000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={reputation={name="Jogu the Drunk", standing="Good Friend"}}, colors={"Dark Gray","Tan"}, budgetCost=1, size="Medium"},
    }
  },

  {
    source={
      id=59698,
      type="vendor",
      faction="Neutral",
      zone="Kun-Lai Summit",
      worldmap="379:5724:6096"
    },
    items={
--       {decorID=3879, source={type="vendor", itemID=247739, costs={{currency="10000000", currencytype="money"},{currency="16000000", currencytype="money"}}}, requirements={quest={id=30612}}, colors={"Copper","Dark Gray","Light Brown"}, budgetCost=100, size="Large"}, -- DNT / do not use
      {decorID=15595, source={type="vendor", itemID=264349, currency="10000000", currencytype="money"}, requirements={quest={id=30612}}, colors={"Copper","Dark Gray","Light Brown"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=59908,
      type="vendor",
      faction="Neutral",
      zone="Either Shrine in Vale of Eternal Blossoms",
      worldmap="390:6320:2210"
    },
    items={
--       {decorID=3879, source={type="vendor", itemID=247739, costs={{currency="10000000", currencytype="money"},{currency="16000000", currencytype="money"}}}, requirements={quest={id=30612}}, colors={"Copper","Dark Gray","Light Brown"}, budgetCost=100, size="Large"}, -- DNT / do not use
      {decorID=27682, source={type="vendor", name="Jaluu the Generous", zone="Vale of Eternal Blossoms", faction="Horde", worldmap="390:6320:2210", itemID=285166, currency="10000000", currencytype="money"}, requirements={reputation={name="The Golden Lotus", standing="Revered"}}, budgetCost=5, size="Huge", expansion="Mists of Pandaria", verified=true},
    }
  },

  {
    source={
      id=62088,
      type="vendor",
      faction="Neutral",
      zone="Vale of Eternal Blossoms",
      worldmap="1530:8330:2826"
    },
    items={
      {decorID=767, source={type="vendor", itemID=245332, currency="20000000", currencytype="money"}, requirements={achievement={id=61467}}, colors={"Brown","Copper","Dark Brown"}, budgetCost=1, size="Tiny"},
      {decorID=11453, source={type="vendor", itemID=257351, currency="20000000", currencytype="money"}, requirements={achievement={id=42189}}, colors={"Dark Brown","Forest Green"}, budgetCost=1, size="Small"},
      {decorID=11456, source={type="vendor", itemID=257354, currency="20000000", currencytype="money"}, requirements={achievement={id=42187}}, colors={"Light Purple","Purple","Tan"}, budgetCost=1, size="Small"},
      {decorID=11457, source={type="vendor", itemID=257355, currency="20000000", currencytype="money"}, requirements={achievement={id=42188}}, colors={"Copper","Dark Brown","Dark Purple"}, budgetCost=1, size="Small"},
      {decorID=21857, source={type="vendor", itemID=271971, currency="20000000", currencytype="money"}, requirements={achievement={id=61442}}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=62088,
      type="vendor",
      faction="Neutral",
      zone="Vale of Eternal Blossoms",
      worldmap="390:8278:3075"
    },
    items={
      {decorID=767, source={type="vendor", itemID=245332, currency="20000000", currencytype="money"}, requirements={achievement={id=61467}}, colors={"Brown","Copper","Dark Brown"}, budgetCost=1, size="Tiny"},
      {decorID=11453, source={type="vendor", itemID=257351, currency="20000000", currencytype="money"}, requirements={achievement={id=42189}}, colors={"Dark Brown","Forest Green"}, budgetCost=1, size="Small"},
      {decorID=11456, source={type="vendor", itemID=257354, currency="20000000", currencytype="money"}, requirements={achievement={id=42187}}, colors={"Light Purple","Purple","Tan"}, budgetCost=1, size="Small"},
      {decorID=11457, source={type="vendor", itemID=257355, currency="20000000", currencytype="money"}, requirements={achievement={id=42188}}, colors={"Copper","Dark Brown","Dark Purple"}, budgetCost=1, size="Small"},
      {decorID=21857, source={type="vendor", itemID=271971, currency="20000000", currencytype="money"}, requirements={achievement={id=61442}}, budgetCost=1, size="Small"},
      {decorID=28339, source={type="vendor", name="Lali the Assistant", zone="Vale of Eternal Blossoms", faction="Neutral", worldmap="390:8280:3080", itemID=283463, currency="20000000", currencytype="money"}, requirements={achievement={id=63604}}, budgetCost=1, size="Small", expansion="Battle for Azeroth", verified=true},
      {decorID=28496, source={type="vendor", name="Lali the Assistant", zone="Vale of Eternal Blossoms", faction="Neutral", worldmap="390:8280:3080", itemID=283453, currency="20000000", currencytype="money"}, requirements={achievement={id=63712}}, budgetCost=1, size="Small", expansion="Battle for Azeroth", verified=true},
      {decorID=28582, source={type="vendor", name="Lali the Assistant", zone="Vale of Eternal Blossoms", faction="Neutral", worldmap="390:8280:3080", itemID=283475, currency="20000000", currencytype="money"}, requirements={achievement={id=63710}}, budgetCost=3, size="Medium", expansion="Dragonflight", verified=true},
      {decorID=28340, source={type="vendor", name="Lali the Assistant", zone="Vale of Eternal Blossoms", faction="Neutral", worldmap="390:8280:3080", itemID=281626, currency="20000000", currencytype="money"}, requirements={achievement={id=63691}}, budgetCost=1, size="Small", expansion="Warlords of Draenor", verified=true},
    }
  },

  {
    source={
      id=62088,
      type="vendor",
      faction="Neutral",
      zone="Vale of Eternal Blossoms",
      worldmap="433:2388:2179"
    },
    items={
      {decorID=767, source={type="vendor", itemID=245332, currency="20000000", currencytype="money"}, requirements={achievement={id=61467}}, colors={"Brown","Copper","Dark Brown"}, budgetCost=1, size="Tiny"},
      {decorID=11453, source={type="vendor", itemID=257351, currency="20000000", currencytype="money"}, requirements={achievement={id=42189}}, colors={"Dark Brown","Forest Green"}, budgetCost=1, size="Small"},
      {decorID=11456, source={type="vendor", itemID=257354, currency="20000000", currencytype="money"}, requirements={achievement={id=42187}}, colors={"Light Purple","Purple","Tan"}, budgetCost=1, size="Small"},
      {decorID=11457, source={type="vendor", itemID=257355, currency="20000000", currencytype="money"}, requirements={achievement={id=42188}}, colors={"Copper","Dark Brown","Dark Purple"}, budgetCost=1, size="Small"},
      {decorID=21857, source={type="vendor", itemID=271971, currency="20000000", currencytype="money"}, requirements={achievement={id=61442}}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=64001,
      type="vendor",
      faction="Horde",
      zone="Shrine of Two Moons",
      worldmap="390:6260:2320"
    },
    items={
      {decorID=3869, source={type="vendor", itemID=247729, costs={{currency="2400000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={quest={id=31230}}, colors={"Amber","Copper","Dark Brown"}, budgetCost=3, size="Large"},
      {decorID=15605, source={type="vendor", itemID=264362, currency="5000000", currencytype="money"}, requirements={quest={id=30000}}, colors={"Dark Brown","Gold","Royal Blue"}, budgetCost=3, size="Large"},
    }
  },


  {
    source={
      id=64032,
      type="vendor",
      faction="Alliance",
      zone="Shrine of Seven Stars",
      worldmap="390:8580:6060"
    },
    items={
      {decorID=15605, source={type="vendor", itemID=264362, currency="5000000", currencytype="money"}, requirements={quest={id=30000}}, colors={"Dark Brown","Gold","Royal Blue"}, budgetCost=3, size="Large"},
    }
  },

  {
    source={
      id=64032,
      type="vendor",
      faction="Neutral",
      zone="Vale of Eternal Blossoms - Shrine of Seven Stars",
      worldmap="390:8520:6160"
    },
    items={
      {decorID=3869, source={type="vendor", itemID=247729, costs={{currency="2400000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={quest={id=31230}}, colors={"Amber","Copper","Dark Brown"}, budgetCost=3, size="Large"},
    }
  },

  {
    source={
      id=64605,
      type="vendor",
      faction="Neutral",
      zone="Vale of Eternal Blossoms",
      worldmap="1530:8274:2677"
    },
    items={
      {decorID=1172, source={type="vendor", itemID=245512, currency="2400000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Friendly"}}, colors={"Dark Brown","Light Brown"}, budgetCost=1, size="Small"},
      {decorID=3832, source={type="vendor", itemID=247662, currency="4000000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Honored"}}, colors={"Dark Brown","Dark Gray","Silver"}, budgetCost=3, size="Medium"},
      {decorID=3833, source={type="vendor", itemID=247663, currency="16000000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Revered"}}, colors={"Dark Brown","Red","Silver"}, budgetCost=5, size="Huge"},
      {decorID=3993, source={type="vendor", itemID=247855, currency="2400000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Honored"}}, colors={"Amber","Dark Brown","Red"}, budgetCost=1, size="Small"},
      {decorID=3995, source={type="vendor", itemID=247858, currency="16000000", currencytype="money"}, requirements={quest={id=32816}}, colors={"Dark Brown","Gray"}, budgetCost=5, size="Huge"},
      {decorID=11873, source={type="vendor", itemID=258147, currency="8000000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Revered"}}, colors={"Dark Brown","Deep Red"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=64605,
      type="vendor",
      faction="Neutral",
      zone="Vale of Eternal Blossoms",
      worldmap="390:8223:2927"
    },
    items={
      {decorID=1172, source={type="vendor", itemID=245512, currency="2400000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Friendly"}}, colors={"Dark Brown","Light Brown"}, budgetCost=1, size="Small"},
      {decorID=3832, source={type="vendor", itemID=247662, currency="4000000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Honored"}}, colors={"Dark Brown","Dark Gray","Silver"}, budgetCost=3, size="Medium"},
      {decorID=3833, source={type="vendor", itemID=247663, currency="16000000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Revered"}}, colors={"Dark Brown","Red","Silver"}, budgetCost=5, size="Huge"},
      {decorID=3993, source={type="vendor", itemID=247855, currency="2400000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Honored"}}, colors={"Amber","Dark Brown","Red"}, budgetCost=1, size="Small"},
      {decorID=3995, source={type="vendor", itemID=247858, currency="16000000", currencytype="money"}, requirements={quest={id=32816}}, colors={"Dark Brown","Gray"}, budgetCost=5, size="Huge"},
      {decorID=11873, source={type="vendor", itemID=258147, currency="8000000", currencytype="money"}, requirements={reputation={name="The Lorewalkers", standing="Revered"}}, colors={"Dark Brown","Deep Red"}, budgetCost=5, size="Large"},
    }
  },
  {
    source={
      id=118828,
      type="vendor",
      faction="Neutral",
      zone="Timeless Isle",
      worldmap="554:4300:5560"
    },
    items={
      {decorID=31697, source={type="vendor", name="Mistweaver Xia", zone="Timeless Isle", faction="Neutral", worldmap="554:4300:5560", itemID=287705, currency="150", currencytype=1166}, note="Mists of Pandaria Timewalking", budgetCost=5, size="Large", expansion="Mists of Pandaria", verified=true},
      {decorID=31698, source={type="vendor", name="Mistweaver Xia", zone="Timeless Isle", faction="Neutral", worldmap="554:4300:5560", itemID=287707, currency="150", currencytype=1166}, note="Mists of Pandaria Timewalking", budgetCost=5, size="Large", expansion="Mists of Pandaria", verified=true},
      {decorID=31699, source={type="vendor", name="Mistweaver Xia", zone="Timeless Isle", faction="Neutral", worldmap="554:4300:5560", itemID=287709, currency="60", currencytype=1166}, note="Mists of Pandaria Timewalking", budgetCost=3, size="Large", expansion="Mists of Pandaria", verified=true},
      {decorID=31719, source={type="vendor", name="Mistweaver Xia", zone="Timeless Isle", faction="Neutral", worldmap="554:4300:5560", itemID=287711, currency="60", currencytype=1166}, note="Mists of Pandaria Timewalking", budgetCost=3, size="Medium", expansion="Mists of Pandaria", verified=true},
    }
  },
  {
    source={
      id=59908,
      type="vendor",
      faction="Alliance",
      zone="Vale of Eternal Blossoms",
      worldmap="390:8420:6280"
    },
    items={
      {decorID=27682, source={type="vendor", name="Jaluu the Generous", zone="Vale of Eternal Blossoms", faction="Alliance", worldmap="390:8420:6280", itemID=285166, currency="10000000", currencytype="money"}, requirements={reputation={name="The Golden Lotus", standing="Revered"}}, budgetCost=5, size="Huge", expansion="Mists of Pandaria", verified=true},
    }
  },
}
