local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Vendors = NS.Data.Vendors or {}

NS.Data.Vendors["Classic"] = NS.Data.Vendors["Classic"] or {}

NS.Data.Vendors["Classic"]["EasternKingdoms"] = {
  {
    source={
      id=955,
      type="vendor",
      faction="Alliance",
      zone="Elwynn Forest",
      worldmap="37:2408:7320"
    },
    items={
      {decorID=27217, source={type="vendor", itemID=284223, currency="2500000", currencytype="money"}, budgetCost=5, size="Huge"},
    }
  },

  {
    source={
      id=1247,
      type="vendor",
      faction="Alliance",
      zone="Dun Morogh",
      worldmap="469:9392:7091"
    },
    items={
      {decorID=11130, source={type="vendor", itemID=256330, costs={{currency="1900000", currencytype="money"},{currency="8000000", currencytype="money"}}}, colors={"Dark Gray","Tan"}, expansion="Midnight", budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=2140,
      type="vendor",
      faction="Horde",
      zone="Silverpine Forest",
      worldmap="21:4406:3968"
    },
    items={
      {decorID=11498, source={type="vendor", itemID=257412, currency="1425000", currencytype="money"}, requirements={quest={id=27550}}, colors={"Black","Dark Brown"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=3178,
      type="vendor",
      faction="Alliance",
      zone="Wetlands",
      worldmap="56:0627:5745"
    },
    items={
      {decorID=11495, source={type="vendor", itemID=257405, currency="2000000", currencytype="money"}, colors={"Black","Dark Brown"}, budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=13217,
      type="vendor",
      faction="Alliance",
      zone="Hillsbrad Foothills",
      worldmap="25:4480:4640"
    },
    items={
      {decorID=2241, source={type="vendor", itemID=246424, costs={{currency="1", itemID=137642}}}, colors={"Copper","Dark Brown"}, budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=14624,
      type="vendor",
      faction="Neutral",
      zone="Searing Gorge",
      worldmap="32:3860:2870"
    },
    items={
      {decorID=1315, source={type="vendor", itemID=245333, currency="1500000", currencytype="money"}, requirements={quest={id=28035}}, colors={"Dark Gray","Gray"}, budgetCost=1, size="Small"},
      {decorID=2226, source={type="vendor", itemID=246409, currency="7000000", currencytype="money"}, requirements={quest={id=28064}}, colors={"Dark Gray","Gray"}, budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=44114,
      type="vendor",
      faction="Alliance",
      zone="Duskwood",
      worldmap="47:2027:5835"
    },
    items={
      {decorID=1833, source={type="vendor", itemID=245624, currency="1500000", currencytype="money"}, requirements={quest={id=26760}}, colors={"Dark Brown"}, budgetCost=1, size="Large"},
      {decorID=11305, source={type="vendor", itemID=256905, currency="1750000", currencytype="money"}, requirements={quest={id=26754}}, colors={"Black"}, budgetCost=1, size="Medium"},
    }
  },

  {
    source={
      id=44337,
      type="vendor",
      faction="Alliance",
      zone="Surwich, Blasted Lands",
      worldmap="17:4580:8860"
    },
    items={
      {decorID=1481, source={type="vendor", itemID=244777, currency="11000000", currencytype="money"}, requirements={quest={id=25720}}, colors={"Black"}, budgetCost=5, size="Huge"},
    }
  },

  {
    source={
      id=45417,
      type="vendor",
      faction="Neutral",
      zone="Light's Hope Chapel",
      worldmap="23:7380:5220"
    },
    items={
      {decorID=4813, source={type="vendor", itemID=248796, currency="30000000", currencytype="money"}, requirements={achievement={id=5442}}, colors={"Dark Brown","Navy Blue","Royal Blue"}, budgetCost=5, size="Huge"},
    }
  },

  {
    source={
      id=49386,
      type="vendor",
      faction="Alliance",
      zone="Twilight Highlands",
      worldmap=""
    },
    items={
      {decorID=1998, source={type="vendor", itemID=246108, currency="20000000", currencytype="money"}, requirements={reputation={name="Wildhammer Clan", standing="Honored"}}, colors={"Beige","Copper","Dark Brown"}, budgetCost=1, size="Tiny"},
      {decorID=2242, source={type="vendor", itemID=246425, currency="4000000", currencytype="money"}, requirements={reputation={name="Wildhammer Clan", standing="Friendly"}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=49877,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap="84:6700:7200"
    },
    items={
      {decorID=4402, source={type="vendor", itemID=248333, costs={{currency="950000", currencytype="money"},{currency="1000000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Honored"}}, colors={"Dark Brown","Dark Gray","Navy Blue"}, budgetCost=5, size="Large"},
      {decorID=4405, source={type="vendor", itemID=248336, costs={{currency="2850000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={quest={id=59583}}, colors={"Dark Brown","Dark Gray","Silver"}, budgetCost=3, size="Large"},
      {decorID=4443, source={type="vendor", itemID=248617, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Revered"}}, colors={"Dark Gray","Tan"}, budgetCost=3, size="Medium"},
      {decorID=4444, source={type="vendor", itemID=248618, costs={{currency="1900000", currencytype="money"},{currency="2000000", currencytype="money"}}}, requirements={quest={id=26270}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=4445, source={type="vendor", itemID=248619, costs={{currency="2375000", currencytype="money"},{currency="2500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Exalted"}}, colors={"Dark Brown","Navy Blue","Royal Blue"}, budgetCost=5, size="Huge"},
      {decorID=4446, source={type="vendor", itemID=248620, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Revered"}}, colors={"Dark Brown","Tan"}, budgetCost=3, size="Large"},
      {decorID=4447, source={type="vendor", itemID=248621, costs={{currency="2850000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={quest={id=26390}}, colors={"Black","Dark Brown"}, budgetCost=3, size="Large"},
      {decorID=4487, source={type="vendor", itemID=248662, costs={{currency="4750000", currencytype="money"},{currency="5000000", currencytype="money"}}}, requirements={quest={id=543}}, colors={"Navy Blue","Olive","Royal Blue"}, budgetCost=5, size="Huge"},
      {decorID=4490, source={type="vendor", itemID=248665, costs={{currency="2375000", currencytype="money"},{currency="2500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Exalted"}}, colors={"Dark Gray","Navy Blue","Royal Blue"}, budgetCost=5, size="Huge"},
      {decorID=4811, source={type="vendor", itemID=248794, costs={{currency="475000", currencytype="money"},{currency="500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Friendly"}}, colors={"Black","Dark Brown","Dark Gray"}, budgetCost=1, size="Medium"},
      {decorID=4812, source={type="vendor", itemID=248795, costs={{currency="712500", currencytype="money"},{currency="750000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Friendly"}}, colors={"Dark Brown","Dark Gray"}, budgetCost=1, size="Medium"},
      {decorID=4814, source={type="vendor", itemID=248797, currency="500000", currencytype="money"}, requirements={quest={id=26229}}, colors={"Dark Brown","Red","Yellow"}, budgetCost=1, size="Tiny"},
      {decorID=4815, source={type="vendor", itemID=248798, costs={{currency="1900000", currencytype="money"},{currency="2000000", currencytype="money"}}}, requirements={quest={id=54}}, colors={"Dark Brown","Dark Gray","Light Gray"}, budgetCost=1, size="Small"},
      {decorID=4819, source={type="vendor", itemID=248801, costs={{currency="950000", currencytype="money"},{currency="1000000", currencytype="money"}}}, requirements={quest={id=26297}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=5115, source={type="vendor", itemID=248938, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={quest={id=60}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=5116, source={type="vendor", itemID=248939, costs={{currency="950000", currencytype="money"},{currency="1000000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Honored"}}, colors={"Bronze","Dark Gray"}, budgetCost=3, size="Medium"},
      {decorID=9242, source={type="vendor", itemID=253168, costs={{currency="10000", currencytype="money"},{currency="9500", currencytype="money"},{currency="8000", currencytype="money"}}}, colors={"Dark Brown","Dark Gray","Teal"}, budgetCost=1, size="Small"},
      {decorID=11274, source={type="vendor", itemID=256673, costs={{currency="9500000", currencytype="money"},{currency="10000000", currencytype="money"}}}, requirements={quest={id=7604}}, colors={"Dark Gray","Gray"}, budgetCost=5, size="Huge"},
      {decorID=27217, source={type="vendor", itemID=284223, currency="2500000", currencytype="money"}, budgetCost=5, size="Huge"},
    }
  },


  {
    source={
      id=50309,
      type="vendor",
      faction="Alliance",
      zone="Dun Morogh",
      worldmap="87:5600:4700"
    },
    items={
      {decorID=2243, source={type="vendor", itemID=246426, costs={{currency="5700000", currencytype="money"},{currency="6000000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Honored"}}, colors={"Dark Brown","Royal Blue"}, budgetCost=3, size="Large"},
      {decorID=2333, source={type="vendor", itemID=246490, costs={{currency="2375000", currencytype="money"},{currency="2500000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Friendly"}}, colors={"Dark Gray"}, budgetCost=1, size="Medium"},
      {decorID=2334, source={type="vendor", itemID=246491, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Friendly"}}, colors={"Dark Gray"}, budgetCost=1, size="Large"},
      {decorID=8982, source={type="vendor", itemID=252010, costs={{currency="4275000", currencytype="money"},{currency="4500000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Honored"}}, colors={"Copper","Dark Brown","Dark Gray"}, budgetCost=3, size="Medium"},
      {decorID=11133, source={type="vendor", itemID=256333, costs={{currency="9500000", currencytype="money"},{currency="10000000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Revered"}}, colors={"Dark Brown","Dark Purple","Gray"}, expansion="Midnight", budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=68363,
      type="vendor",
      faction="Alliance",
      zone="Bizmo's Brawlpub",
      worldmap=""
    },
    items={
      {decorID=10913, source={type="vendor", itemID=255840, currency="80000000", currencytype="money"}, requirements={reputation={name="Brawl'gar Arena", standing="Rank 7"}}, colors={"Dark Brown","Olive","Tan"}, budgetCost=1, size="Small"},
      {decorID=12263, source={type="vendor", itemID=259071, currency="40000000", currencytype="money"}, requirements={reputation={name="Brawl'gar Arena", standing="Rank 5"}}, colors={"Dark Brown","Dark Gray","Gray"}, budgetCost=3, size="Large"},
      {decorID=14815, source={type="vendor", itemID=263026, currency="5000000", currencytype="money"}, requirements={reputation={name="Brawl'gar Arena", standing="Rank 2"}}, colors={"Dark Brown","Gray","Tan"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=115805,
      type="vendor",
      faction="Neutral",
      zone="Burning Steppes",
      worldmap="36:4680:4460"
    },
    items={
      {decorID=11131, source={type="vendor", itemID=256331, currency="4500000", currencytype="money"}, requirements={quest={id=28183}}, colors={"Copper","Dark Brown","Olive"}, expansion="Midnight", budgetCost=3, size="Large"},
    }
  },

  {
    source={
      id=211065,
      type="vendor",
      faction="Alliance",
      zone="Stormglen Village, Gilneas",
      worldmap="217:6040:9240"
    },
    items={
      {decorID=857, source={type="vendor", itemID=245520, currency="1500000", currencytype="money"}, requirements={achievement={id=19719}}, colors={"Black","Dark Brown","Dark Gray"}, budgetCost=1, size="Small"},
      {decorID=859, source={type="vendor", itemID=245516, currency="750000", currencytype="money"}, colors={"Black","Dark Gray"}, budgetCost=3, size="Medium"},
      {decorID=860, source={type="vendor", itemID=245515, currency="750000", currencytype="money"}, colors={"Copper","Dark Brown","Dark Gray"}, budgetCost=3, size="Large"},
      {decorID=1795, source={type="vendor", itemID=245604, currency="1000000", currencytype="money"}, colors={"Dark Brown","Deep Red"}, budgetCost=3, size="Large"},
      {decorID=1826, source={type="vendor", itemID=245617, currency="1000000", currencytype="money"}, colors={"Black"}, budgetCost=1, size="Small"},
      {decorID=11944, source={type="vendor", itemID=258301, currency="1250000", currencytype="money"}, colors={"Dark Gray","Gray","Light Gray"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=249196,
      type="vendor",
      faction="Neutral",
      zone="Twilight Highlands",
      worldmap="241:4960:8120"
    },
    items={
      {decorID=714, source={type="vendor", itemID=245284, costs={{currency="3000", currencytype=2815},{currency="50", currencytype=3319}}}, colors={"Dark Brown","Purple","Tan"}, budgetCost=1, size="Small"},
      {decorID=1227, source={type="vendor", itemID=251997, costs={{currency="5000", currencytype=2815},{currency="75", currencytype=3319}}}, colors={"Crimson","Dark Brown","Tan"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=1236, source={type="vendor", itemID=245330, costs={{currency="3000", currencytype=2815},{currency="50", currencytype=3319}}}, colors={"Bronze","Dark Brown","Gold"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=252312,
      type="vendor",
      faction="Neutral",
      zone="Dornogal",
      worldmap="2339:5284:6800"
    },
    items={
      {decorID=1693, source={type="vendor", itemID=245259, currency="500000", currencytype="money"}, colors={"Light Purple","Navy Blue","Tan"}, budgetCost=1, size="Small"},
      {decorID=1861, source={type="vendor", itemID=245655, currency="10", currencytype=2003}, colors={"Cyan","Navy Blue","Royal Blue"}, budgetCost=1, size="Small"},
      {decorID=2330, source={type="vendor", itemID=246487, currency="750000", currencytype="money"}, colors={"Dark Purple","Silver","Tan"}, budgetCost=3, size="Large"},
      {decorID=2433, source={type="vendor", itemID=246601, costs={{currency="10", itemID=166846}}}, colors={"Dark Gray","Silver"}, budgetCost=1, size="Small"},
      {decorID=4022, source={type="vendor", itemID=247908, costs={{currency="300000", currencytype="money"},{currency="50", currencytype=1220}}}, colors={"Dark Gray","Light Purple","Orange"}, budgetCost=1, size="Small"},
      {decorID=4029, source={type="vendor", itemID=247915, currency="1000000", currencytype="money"}, colors={"Dark Gray","Gray","Purple"}, budgetCost=3, size="Large"},
      {decorID=4172, source={type="vendor", itemID=248116, currency="750000", currencytype="money"}, colors={"Bronze","Dark Brown","Royal Blue"}, budgetCost=1, size="Medium"},
      {decorID=5111, source={type="vendor", itemID=248934}, colors={"Amber","Copper","Dark Brown"}, budgetCost=3, size="Large"},
      {decorID=9242, source={type="vendor", itemID=253168, costs={{currency="10000", currencytype="money"},{currency="9500", currencytype="money"},{currency="8000", currencytype="money"}}}, colors={"Dark Brown","Dark Gray","Teal"}, budgetCost=1, size="Small"},
      {decorID=9247, source={type="vendor", itemID=253173, currency="200000", currencytype="money"}, requirements={quest={id=92572}}, colors={"Dark Brown","Dark Gray","Tan"}, budgetCost=5, size="Large"},
      {decorID=10962, source={type="vendor", itemID=256168, currency="10", currencytype=2003}, colors={"Bronze","Dark Brown","Yellow"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=253227,
      type="vendor",
      faction="Neutral",
      zone="Twilight Highlands",
      worldmap="241:4974:2957"
    },
    items={
      {decorID=1998, source={type="vendor", itemID=246108, currency="20000000", currencytype="money"}, requirements={reputation={name="Wildhammer Clan", standing="Honored"}}, colors={"Beige","Copper","Dark Brown"}, budgetCost=1, size="Tiny"},
      {decorID=2242, source={type="vendor", itemID=246425, currency="4000000", currencytype="money"}, requirements={reputation={name="Wildhammer Clan", standing="Friendly"}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=2244, source={type="vendor", itemID=246427, currency="10000000", currencytype="money"}, requirements={quest={id=28244}}, colors={"Dark Gray","Royal Blue"}, budgetCost=5, size="Large"},
      {decorID=2245, source={type="vendor", itemID=246428, currency="15000000", currencytype="money"}, requirements={quest={id=28655}}, colors={"Cyan","Dark Gray","Royal Blue"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=253232,
      type="vendor",
      faction="Alliance",
      zone="The Library, Ironforge",
      worldmap="87:7580:0940"
    },
    items={
      {decorID=2228, source={type="vendor", itemID=246411, currency="7000000", currencytype="money"}, colors={"Black","Dark Brown"}, budgetCost=3, size="Large"},
      {decorID=2229, source={type="vendor", itemID=246412, currency="4500000", currencytype="money"}, colors={"Dark Brown"}, budgetCost=1, size="Medium"},
    }
  },


  {
    source={
      id=253235,
      type="vendor",
      faction="Alliance",
      zone="Dun Morogh",
      worldmap="87:2481:4396"
    },
    items={
      {decorID=1118, source={type="vendor", itemID=245427, currency="12000000", currencytype="money"}, requirements={quest={id=53566}}, colors={"Dark Gray"}, budgetCost=5, size="Large"},
      {decorID=1216, source={type="vendor", itemID=245426, currency="7000000", currencytype="money"}, requirements={achievement={id=4859}}, colors={"Bronze","Dark Brown","Red"}, budgetCost=1, size="Small"},
      {decorID=2243, source={type="vendor", itemID=246426, costs={{currency="5700000", currencytype="money"},{currency="6000000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Honored"}}, colors={"Dark Brown","Royal Blue"}, budgetCost=3, size="Large"},
      {decorID=2333, source={type="vendor", itemID=246490, costs={{currency="2375000", currencytype="money"},{currency="2500000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Friendly"}}, colors={"Dark Gray"}, budgetCost=1, size="Medium"},
      {decorID=2334, source={type="vendor", itemID=246491, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Friendly"}}, colors={"Dark Gray"}, budgetCost=1, size="Large"},
      {decorID=8982, source={type="vendor", itemID=252010, costs={{currency="4275000", currencytype="money"},{currency="4500000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Honored"}}, colors={"Copper","Dark Brown","Dark Gray"}, budgetCost=3, size="Medium"},
      {decorID=11133, source={type="vendor", itemID=256333, costs={{currency="9500000", currencytype="money"},{currency="10000000", currencytype="money"}}}, requirements={reputation={name="Ironforge", standing="Revered"}}, colors={"Dark Brown","Dark Purple","Gray"}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=11160, source={type="vendor", itemID=256425, currency="3500000", currencytype="money"}, requirements={achievement={id=8316}}, colors={"Dark Brown","Dark Gray"}, expansion="Midnight", budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=254603,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap="84:7783:6577"
    },
    items={
      {decorID=3880, source={type="vendor", itemID=247740, currency="2000", currencytype=1792}, requirements={achievement={id=6981}}, colors={"Dark Brown","Orange","Teal"}, budgetCost=1, size="Medium"},
      {decorID=3881, source={type="vendor", itemID=247741, currency="1000", currencytype=1792}, requirements={achievement={id=6981}}, colors={"Beige","Teal"}, budgetCost=1, size="Small"},
      {decorID=3884, source={type="vendor", itemID=247744, currency="1000", currencytype=1792}, requirements={achievement={id=231}}, colors={"Copper","Dark Brown","Navy Blue"}, budgetCost=3, size="Medium"},
      {decorID=3886, source={type="vendor", itemID=247746, currency="800", currencytype=1792}, requirements={achievement={id=200}}, colors={"Blue","Dark Brown","Gold"}, budgetCost=3, size="Medium"},
      {decorID=3890, source={type="vendor", itemID=247750, currency="2500", currencytype=1792}, requirements={achievement={id=40612}}, colors={"Brown","Crimson","Deep Red"}, budgetCost=3, size="Large"},
      {decorID=3893, source={type="vendor", itemID=247756, currency="1000", currencytype=1792}, requirements={achievement={id=1157}}, colors={"Dark Brown","Tan","White"}, budgetCost=3, size="Medium"},
      {decorID=3894, source={type="vendor", itemID=247757, currency="600", currencytype=1792}, requirements={achievement={id=158}}, colors={"Dark Brown","Gray","Navy Blue"}, budgetCost=3, size="Large"},
      {decorID=3895, source={type="vendor", itemID=247758, currency="1200", currencytype=1792}, requirements={achievement={id=221}}, colors={"Dark Gray","Gray","Navy Blue"}, budgetCost=3, size="Large"},
      {decorID=3898, source={type="vendor", itemID=247761, currency="400", currencytype=1792}, requirements={achievement={id=212}}, colors={"Dark Brown","Dark Gray"}, budgetCost=3, size="Large"},
      {decorID=3899, source={type="vendor", itemID=247762, currency="300", currencytype=1792}, requirements={achievement={id=213}}, colors={"Dark Brown","Forest Green","Gold"}, budgetCost=3, size="Medium"},
      {decorID=3900, source={type="vendor", itemID=247763, costs={{currency="5", itemID=137642}}}, requirements={achievement={id=61683}}, colors={"Amber","Dark Brown","Red"}, budgetCost=3, size="Medium"},
      {decorID=3902, source={type="vendor", itemID=247765, costs={{currency="5", itemID=137642}}}, requirements={achievement={id=61687}}, colors={"Dark Brown","Green","Orange"}, budgetCost=3, size="Medium"},
      {decorID=3903, source={type="vendor", itemID=247766, costs={{currency="5", itemID=137642}}}, requirements={achievement={id=61688}}, colors={"Copper","Dark Brown","Gold"}, budgetCost=3, size="Medium"},
      {decorID=3905, source={type="vendor", itemID=247768, costs={{currency="5", itemID=137642}}}, requirements={achievement={id=61684}}, colors={"Amber","Dark Brown","Royal Blue"}, budgetCost=3, size="Medium"},
      {decorID=3906, source={type="vendor", itemID=247769, costs={{currency="5", itemID=137642}}}, requirements={achievement={id=61685}}, colors={"Dark Brown","Royal Blue","Yellow"}, budgetCost=3, size="Medium"},
      {decorID=3907, source={type="vendor", itemID=247770, costs={{currency="2", itemID=137642}}}, requirements={achievement={id=61686}}, colors={"Royal Blue","Yellow"}, budgetCost=3, size="Medium"},
      {decorID=9244, source={type="vendor", itemID=253170, currency="750", currencytype=1792}, requirements={achievement={id=40210}}, colors={"Dark Brown","Gray","Tan"}, budgetCost=5, size="Large"},
      {decorID=11296, source={type="vendor", itemID=256896, currency="450", currencytype=1792}, requirements={achievement={id=5245}}, colors={"Copper","Dark Brown"}, budgetCost=5, size="Large"},
    }
  },


  {
    source={
      id=256071,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap="84:4926:8009"
    },
    items={
      {decorID=766, source={type="vendor", itemID=239177, currency="20000000", currencytype="money"}, colors={"Dark Brown","Tan"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=768, source={type="vendor", itemID=239179, currency="20000000", currencytype="money"}, colors={"Dark Brown","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=2511, source={type="vendor", itemID=246845, currency="20000000", currencytype="money"}, colors={"Dark Gray","Light Brown","Tan"}, budgetCost=1, size="Tiny"},
      {decorID=2513, source={type="vendor", itemID=246847, currency="20000000", currencytype="money"}, colors={"Dark Brown","Light Brown","Purple"}, budgetCost=1, size="Tiny"},
      {decorID=2514, source={type="vendor", itemID=246848, currency="20000000", currencytype="money"}, colors={"Dark Brown","Gray","Teal"}, budgetCost=1, size="Small"},
      {decorID=2526, source={type="vendor", itemID=246860, currency="20000000", currencytype="money"}, colors={"Dark Gray","Gray","Silver"}, budgetCost=1, size="Tiny"},
    }
  },

  {
    source={
      id=261231,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap="84:4851:6876"
    },
    items={
      {decorID=11287, source={type="vendor", itemID=256764}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=12244, source={type="vendor", itemID=259044, currency="5000000", currencytype="money"}, dyeable=true, colors={"Dark Brown","Dark Gray","Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12245, source={type="vendor", itemID=259045, currency="10000000", currencytype="money"}, dyeable=true, colors={"Dark Brown","Royal Blue","Tan"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=12246, source={type="vendor", itemID=259046, currency="10000000", currencytype="money"}, dyeable=true, colors={"Dark Brown","Royal Blue","Tan"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=12247, source={type="vendor", itemID=259055, currency="10000000", currencytype="money"}, colors={"Beige","Copper","Dark Gray"}, expansion="Midnight", budgetCost=3, size="Large"},
      {decorID=12248, source={type="vendor", itemID=259056, currency="10000000", currencytype="money"}, colors={"Dark Gray","Red","Tan"}, expansion="Midnight", budgetCost=3, size="Large"},
      {decorID=12249, source={type="vendor", itemID=259057, currency="10000000", currencytype="money"}, colors={"Dark Gray","Tan"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=12250, source={type="vendor", itemID=259058, currency="10000000", currencytype="money"}, colors={"Dark Gray","Tan"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=12251, source={type="vendor", itemID=259059, currency="2500000", currencytype="money"}, colors={"Black","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12252, source={type="vendor", itemID=259060, currency="2500000", currencytype="money"}, colors={"Black","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12253, source={type="vendor", itemID=259061, currency="2500000", currencytype="money"}, colors={"Black"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12254, source={type="vendor", itemID=259062, currency="2500000", currencytype="money"}, colors={"Black","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12255, source={type="vendor", itemID=259063, currency="2500000", currencytype="money"}, colors={"Black","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12256, source={type="vendor", itemID=259064, currency="2500000", currencytype="money"}, colors={"Black","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12257, source={type="vendor", itemID=259065, currency="2500000", currencytype="money"}, colors={"Beige","Dark Gray","Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12258, source={type="vendor", itemID=259066, currency="2500000", currencytype="money"}, colors={"Dark Gray","Gray","Tan"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12259, source={type="vendor", itemID=259067, currency="2500000", currencytype="money"}, colors={"Beige","Dark Gray","Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12260, source={type="vendor", itemID=259068, currency="2500000", currencytype="money"}, colors={"Dark Gray","Gray","Tan"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12261, source={type="vendor", itemID=259069, currency="2500000", currencytype="money"}, colors={"Dark Gray","Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12262, source={type="vendor", itemID=259070, currency="2500000", currencytype="money"}, colors={"Dark Gray","Gray","Tan"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=12264, source={type="vendor", itemID=259093, currency="10000000", currencytype="money"}, colors={"Copper","Dark Brown","Tan"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=12265, source={type="vendor", itemID=259094, currency="10000000", currencytype="money"}, dyeable=true, colors={"Bronze","Dark Brown","Royal Blue"}, expansion="Midnight", budgetCost=1, size="Medium"},
      {decorID=14467, source={type="vendor", itemID=260785, currency="15000000", currencytype="money"}, requirements={achievement={id=62387}}, colors={"Dark Gray","Forest Green","Tan"}, budgetCost=5, size="Huge"},
      {decorID=15070, source={type="vendor", itemID=263239}, colors={"Blue","Dark Brown","Tan"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15072, source={type="vendor", itemID=263241}, colors={"Brown","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15073, source={type="vendor", itemID=263242}, colors={"Dark Brown","Light Purple","Olive"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15074, source={type="vendor", itemID=263243}, colors={"Dark Brown","Silver","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15142, source={type="vendor", itemID=263292}, colors={"Cyan","Dark Gray","Light Purple"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15143, source={type="vendor", itemID=263293}, colors={"Light Gray","Light Purple","Purple"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15144, source={type="vendor", itemID=263294}, colors={"Dark Brown","Olive","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15145, source={type="vendor", itemID=263295}, colors={"Brown","Forest Green","Gold"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15146, source={type="vendor", itemID=263296}, colors={"Dark Brown","Forest Green","Tan"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15147, source={type="vendor", itemID=263297}, colors={"Dark Purple","Light Purple","Olive"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15148, source={type="vendor", itemID=263298, currency="5000000", currencytype="money"}, colors={"Navy Blue","Olive","Royal Blue"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15149, source={type="vendor", itemID=263299, currency="5000000", currencytype="money"}, colors={"Crimson","Dark Gray","Deep Red"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15150, source={type="vendor", itemID=263300}, colors={"Dark Purple","Light Purple","Royal Blue"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15151, source={type="vendor", itemID=263301, currency="5000000", currencytype="money"}, colors={"Brown","Dark Brown","Green"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15152, source={type="vendor", itemID=263302}, colors={"Copper","Cyan","Dark Purple"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15153, source={type="vendor", itemID=263303}, colors={"Dark Brown","Navy Blue","Yellow"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15229, source={type="vendor", itemID=263383, currency="2500000", currencytype="money"}, dyeable=true, colors={"Copper","Dark Brown","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15547, source={type="vendor", itemID=264275, currency="10000000", currencytype="money"}, dyeable=true, colors={"Copper","Dark Gray","Deep Red"}, expansion="Midnight", budgetCost=1, size="Medium"},
      {decorID=15548, source={type="vendor", itemID=264276, currency="10000000", currencytype="money"}, dyeable=true, colors={"Dark Gray","Deep Red","Tan"}, expansion="Midnight", budgetCost=1, size="Medium"},
      {decorID=15549, source={type="vendor", itemID=264277, currency="10000000", currencytype="money"}, dyeable=true, colors={"Copper","Deep Red","Purple"}, expansion="Midnight", budgetCost=1, size="Medium"},
      {decorID=15550, source={type="vendor", itemID=264278, currency="5000000", currencytype="money"}, dyeable=true, colors={"Dark Brown","Dark Gray","Gray"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=15551, source={type="vendor", itemID=264279, currency="2500000", currencytype="money"}, dyeable=true, colors={"Blue","Cyan","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15552, source={type="vendor", itemID=264280, currency="2500000", currencytype="money"}, dyeable=true, colors={"Brown","Dark Brown","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=15553, source={type="vendor", itemID=264281, currency="5000000", currencytype="money"}, colors={"Bronze","Brown","Dark Gray"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=15554, source={type="vendor", itemID=264282, currency="7500000", currencytype="money"}, colors={"Bronze","Dark Brown","Dark Purple"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=15555, source={type="vendor", itemID=264283, currency="10000000", currencytype="money"}, colors={"Dark Gray","Silver","Tan"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=15654, source={type="vendor", itemID=264384}, colors={"Gray","Navy Blue","Royal Blue"}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=15668, source={type="vendor", itemID=264396, currency="5000000", currencytype="money"}, dyeable=true, colors={"Gray","Royal Blue","Silver"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=15669, source={type="vendor", itemID=264397, currency="5000000", currencytype="money"}, dyeable=true, colors={"Dark Brown","Navy Blue","Tan"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=16027, source={type="vendor", itemID=264680}, colors={"Cyan","Forest Green","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16028, source={type="vendor", itemID=264681}, colors={"Copper","Dark Brown","Tan"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16029, source={type="vendor", itemID=264682}, colors={"Crimson","Dark Brown","Gold"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16030, source={type="vendor", itemID=264683}, colors={"Crimson","Dark Brown","Tan"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16031, source={type="vendor", itemID=264684}, colors={"Dark Purple","Light Purple","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16032, source={type="vendor", itemID=264685}, colors={"Dark Purple","Light Purple","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16033, source={type="vendor", itemID=264686}, colors={"Beige","Dark Brown","Olive"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16034, source={type="vendor", itemID=264687}, colors={"Dark Purple","Light Gray","Light Purple"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16035, source={type="vendor", itemID=264688}, colors={"Copper","Dark Brown","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16036, source={type="vendor", itemID=264689}, colors={"Blue","Light Gray","Royal Blue"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16037, source={type="vendor", itemID=264690}, colors={"Dark Brown","Forest Green","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16038, source={type="vendor", itemID=264691}, colors={"Crimson","Dark Brown","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16811, source={type="vendor", itemID=265387}, colors={"Dark Brown","Olive"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16812, source={type="vendor", itemID=265388}, colors={"Dark Brown","Gold","Olive"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16813, source={type="vendor", itemID=265389, currency="5000000", currencytype="money"}, colors={"Royal Blue","Tan","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16814, source={type="vendor", itemID=265390}, colors={"Cyan","Navy Blue","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16815, source={type="vendor", itemID=265391}, colors={"Dark Purple","Light Purple","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16816, source={type="vendor", itemID=265392}, colors={"Dark Brown","Dark Purple","Light Purple"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16817, source={type="vendor", itemID=265393}, colors={"Dark Brown","Navy Blue","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16818, source={type="vendor", itemID=265394}, colors={"Dark Gray","Gray","Light Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16819, source={type="vendor", itemID=265395}, colors={"Dark Gray","Gray","Light Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16820, source={type="vendor", itemID=265396}, colors={"Dark Gray","Light Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16821, source={type="vendor", itemID=265397}, colors={"Dark Brown","Gold","Royal Blue"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16822, source={type="vendor", itemID=265398}, colors={"Forest Green","Light Gray","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16964, source={type="vendor", itemID=265544}, colors={"Dark Brown","Royal Blue","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16965, source={type="vendor", itemID=265545}, colors={"Amber","Light Purple","Navy Blue"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16966, source={type="vendor", itemID=265546}, colors={"Forest Green","Light Purple","Purple"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16967, source={type="vendor", itemID=265547}, colors={"Blue","Light Purple","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16968, source={type="vendor", itemID=265548}, colors={"Dark Purple","Light Purple","Teal"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16969, source={type="vendor", itemID=265549}, colors={"Dark Brown","Dark Gray","Gray"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16970, source={type="vendor", itemID=265550}, colors={"Forest Green","Purple"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16971, source={type="vendor", itemID=265551}, colors={"Dark Brown","Navy Blue","Silver"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16972, source={type="vendor", itemID=265552}, colors={"Dark Brown","Navy Blue","Royal Blue"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=16973, source={type="vendor", itemID=265553}, colors={"Amber","Dark Brown","Light Brown"}, expansion="Midnight", budgetCost=1, size="Tiny"},
      {decorID=23706, source={type="vendor", itemID=274731, currency="50000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=24193, source={type="vendor", itemID=274734, currency="50000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=24194, source={type="vendor", itemID=274736, currency="50000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=25936, source={type="vendor", itemID=276873, currency="10000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=29999, source={type="vendor", itemID=285216}, expansion="Midnight", budgetCost=3, size="Small"},
      {decorID=19688, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=268337, currency="50000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Cyan","Dark Gray","Tan"}, budgetCost=5, size="Huge", expansion="Midnight", verified=true},
      {decorID=19689, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=268338, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Dark Gray","Gray","Royal Blue"}, budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=19690, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=268339, currency="20000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Blue","Dark Gray","Tan"}, budgetCost=5, size="Large", expansion="Midnight", verified=true},
      {decorID=19691, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=268340, currency="50000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Dark Gray","Gray","Royal Blue"}, budgetCost=5, size="Large", expansion="Midnight", verified=true},
      {decorID=20166, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=268722, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Cyan","Dark Gray","Tan"}, budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=27076, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=280554, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Forsaken Kingdom promotion.", budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=27077, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=280556, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Forsaken Kingdom promotion.", budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=28350, source={type="vendor", name="Tuuran", zone="Stormwind", faction="Alliance", worldmap="84:4858:6895", itemID=281107, currency="5000000", currencytype="money"}, requirements={achievement={id=63685}}, note="Replacement copy for players who earned the BlizzCon 2026 login reward.", budgetCost=1, size="Small", expansion="Midnight", verified=true},
    }
  },

  {
    source={
      id=273402,
      type="vendor",
      faction="Horde",
      zone="Tirisfal Glades",
      worldmap="18:6080:5260"
    },
    items={
      {decorID=26011, source={type="vendor", itemID=282192}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26012, source={type="vendor", itemID=282194}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26016, source={type="vendor", itemID=282196}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26052, source={type="vendor", itemID=282198}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26053, source={type="vendor", itemID=282200}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26054, source={type="vendor", itemID=282289}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26880, source={type="vendor", itemID=282213}, budgetCost=5, size="Large"},
      {decorID=26881, source={type="vendor", itemID=282202}, budgetCost=5, size="Large"},
      {decorID=26883, source={type="vendor", itemID=282206}, budgetCost=3, size="Medium"},
      {decorID=26884, source={type="vendor", itemID=282208}, budgetCost=5, size="Medium"},
      {decorID=26885, source={type="vendor", itemID=282204}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=273403,
      type="vendor",
      faction="Alliance",
      zone="Elwynn Forest",
      worldmap="37:4210:6600"
    },
    items={
      {decorID=26011, source={type="vendor", itemID=282192}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26012, source={type="vendor", itemID=282194}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26016, source={type="vendor", itemID=282196}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26052, source={type="vendor", itemID=282198}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26053, source={type="vendor", itemID=282200}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26054, source={type="vendor", itemID=282289}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26880, source={type="vendor", itemID=282213}, budgetCost=5, size="Large"},
      {decorID=26881, source={type="vendor", itemID=282202}, budgetCost=5, size="Large"},
      {decorID=26883, source={type="vendor", itemID=282206}, budgetCost=3, size="Medium"},
      {decorID=26884, source={type="vendor", itemID=282208}, budgetCost=5, size="Medium"},
      {decorID=26885, source={type="vendor", itemID=282204}, budgetCost=5, size="Large"},
    }
  },
  {
    source={
      id=101759,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap="84:7660:1660"
    },
    items={
      {decorID=31694, source={type="vendor", name="Kiatke", zone="Stormwind City", faction="Alliance", worldmap="84:7660:1660", itemID=287699, currency="60", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=3, size="Medium", expansion="Cataclysm", verified=true},
      {decorID=31695, source={type="vendor", name="Kiatke", zone="Stormwind City", faction="Alliance", worldmap="84:7660:1660", itemID=287690, currency="60", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=3, size="Medium", expansion="Cataclysm", verified=true},
      {decorID=31696, source={type="vendor", name="Kiatke", zone="Stormwind City", faction="Alliance", worldmap="84:7660:1660", itemID=287688, currency="60", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=3, size="Medium", expansion="Cataclysm", verified=true},
      {decorID=31693, source={type="vendor", name="Kiatke", zone="Stormwind City", faction="Alliance", worldmap="84:7660:1660", itemID=287701, currency="150", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=5, size="Large", expansion="Mists of Pandaria", verified=true},
    }
  },
  {
    source={
      id=50375,
      type="vendor",
      faction="Horde",
      zone="Twilight Highlands",
      worldmap="241:7728:5313"
    },
    items={
      {decorID=28628, source={type="vendor", name="Kuldar Steeltooth", zone="Twilight Highlands", faction="Horde", worldmap="241:7728:5313", itemID=285091, currency="3000000", currencytype="money"}, requirements={quest={id=27503}}, budgetCost=5, size="Large", expansion="Cataclysm", verified=true},
    }
  },
  {
    source={
      id=50382,
      type="vendor",
      faction="Alliance",
      zone="Twilight Highlands",
      worldmap="241:7920:7650"
    },
    items={
      {decorID=28628, source={type="vendor", name="Brundall Chiselgut", zone="Twilight Highlands", faction="Alliance", worldmap="241:7920:7650", itemID=285091, currency="3000000", currencytype="money"}, requirements={quest={id=27502}}, budgetCost=5, size="Large", expansion="Cataclysm", verified=true},
    }
  },
  {
    source={
      id=234555,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap="84:5600:1900"
    },
    items={
      {decorID=31687, source={type="vendor", name="Bobadormu", zone="Stormwind City", faction="Alliance", worldmap="84:5600:1900", itemID=287665, currency="60", currencytype=1166}, note="Classic Timewalking", budgetCost=5, size="Large", verified=true},
      {decorID=31688, source={type="vendor", name="Bobadormu", zone="Stormwind City", faction="Alliance", worldmap="84:5600:1900", itemID=287662, currency="60", currencytype=1166}, note="Classic Timewalking", budgetCost=3, size="Medium", verified=true},
      {decorID=31690, source={type="vendor", name="Bobadormu", zone="Stormwind City", faction="Alliance", worldmap="84:5600:1900", itemID=287649, currency="150", currencytype=1166}, note="Classic Timewalking", budgetCost=5, size="Large", verified=true},
      {decorID=31691, source={type="vendor", name="Bobadormu", zone="Stormwind City", faction="Alliance", worldmap="84:5600:1900", itemID=287652, currency="60", currencytype=1166}, note="Classic Timewalking", budgetCost=1, size="Small", verified=true},
    }
  },

  {
    source={
      id=50307,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap="84:5627:1304"
    },
    items={
      {decorID=858, source={type="vendor", itemID=245518, currency="1500000", currencytype="money"}, requirements={quest={id=24675}}, colors={"Copper","Dark Brown"}, budgetCost=3, size="Medium"},
      {decorID=1829, source={type="vendor", itemID=245620, costs={{currency="500000", currencytype="money"},{currency="4500000", currencytype="money"}}}, requirements={quest={id=14402}}, colors={"Black","Dark Gray"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=100012,
      type="vendor",
      faction="Alliance",
      zone="Dun Morogh",
      worldmap=""
    },
    items={
      {decorID=11130, source={type="vendor", itemID=256330, costs={{currency="1900000", currencytype="money"},{currency="8000000", currencytype="money"}}}, colors={"Dark Gray","Tan"}, expansion="Midnight", budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=152331,
      type="vendor",
      faction="Alliance",
      zone="Stormwind City",
      worldmap=""
    },
    items={
      {decorID=4402, source={type="vendor", itemID=248333, costs={{currency="950000", currencytype="money"},{currency="1000000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Honored"}}, colors={"Dark Brown","Dark Gray","Navy Blue"}, budgetCost=5, size="Large"},
      {decorID=4405, source={type="vendor", itemID=248336, costs={{currency="2850000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={quest={id=59583}}, colors={"Dark Brown","Dark Gray","Silver"}, budgetCost=3, size="Large"},
      {decorID=4443, source={type="vendor", itemID=248617, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Revered"}}, colors={"Dark Gray","Tan"}, budgetCost=3, size="Medium"},
      {decorID=4444, source={type="vendor", itemID=248618, costs={{currency="1900000", currencytype="money"},{currency="2000000", currencytype="money"}}}, requirements={quest={id=26270}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=4445, source={type="vendor", itemID=248619, costs={{currency="2375000", currencytype="money"},{currency="2500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Exalted"}}, colors={"Dark Brown","Navy Blue","Royal Blue"}, budgetCost=5, size="Huge"},
      {decorID=4446, source={type="vendor", itemID=248620, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Revered"}}, colors={"Dark Brown","Tan"}, budgetCost=3, size="Large"},
      {decorID=4447, source={type="vendor", itemID=248621, costs={{currency="2850000", currencytype="money"},{currency="3000000", currencytype="money"}}}, requirements={quest={id=26390}}, colors={"Black","Dark Brown"}, budgetCost=3, size="Large"},
      {decorID=4487, source={type="vendor", itemID=248662, costs={{currency="4750000", currencytype="money"},{currency="5000000", currencytype="money"}}}, requirements={quest={id=543}}, colors={"Navy Blue","Olive","Royal Blue"}, budgetCost=5, size="Huge"},
      {decorID=4490, source={type="vendor", itemID=248665, costs={{currency="2375000", currencytype="money"},{currency="2500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Exalted"}}, colors={"Dark Gray","Navy Blue","Royal Blue"}, budgetCost=5, size="Huge"},
      {decorID=4811, source={type="vendor", itemID=248794, costs={{currency="475000", currencytype="money"},{currency="500000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Friendly"}}, colors={"Black","Dark Brown","Dark Gray"}, budgetCost=1, size="Medium"},
      {decorID=4812, source={type="vendor", itemID=248795, costs={{currency="712500", currencytype="money"},{currency="750000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Friendly"}}, colors={"Dark Brown","Dark Gray"}, budgetCost=1, size="Medium"},
      {decorID=4814, source={type="vendor", itemID=248797, currency="500000", currencytype="money"}, requirements={quest={id=26229}}, colors={"Dark Brown","Red","Yellow"}, budgetCost=1, size="Tiny"},
      {decorID=4815, source={type="vendor", itemID=248798, costs={{currency="1900000", currencytype="money"},{currency="2000000", currencytype="money"}}}, requirements={quest={id=54}}, colors={"Dark Brown","Dark Gray","Light Gray"}, budgetCost=1, size="Small"},
      {decorID=4819, source={type="vendor", itemID=248801, costs={{currency="950000", currencytype="money"},{currency="1000000", currencytype="money"}}}, requirements={quest={id=26297}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=5115, source={type="vendor", itemID=248938, costs={{currency="1425000", currencytype="money"},{currency="1500000", currencytype="money"}}}, requirements={quest={id=60}}, colors={"Copper","Dark Brown"}, budgetCost=1, size="Small"},
      {decorID=5116, source={type="vendor", itemID=248939, costs={{currency="950000", currencytype="money"},{currency="1000000", currencytype="money"}}}, requirements={reputation={name="Stormwind", standing="Honored"}}, colors={"Bronze","Dark Gray"}, budgetCost=3, size="Medium"},
      {decorID=9242, source={type="vendor", itemID=253168, costs={{currency="10000", currencytype="money"},{currency="9500", currencytype="money"},{currency="8000", currencytype="money"}}}, colors={"Dark Brown","Dark Gray","Teal"}, budgetCost=1, size="Small"},
      {decorID=11274, source={type="vendor", itemID=256673, costs={{currency="9500000", currencytype="money"},{currency="10000000", currencytype="money"}}}, requirements={quest={id=7604}}, colors={"Dark Gray","Gray"}, budgetCost=5, size="Huge"},
      {decorID=27217, source={type="vendor", itemID=284223, currency="2500000", currencytype="money"}, budgetCost=5, size="Huge"},
    }
  },

  {
    source={
      id=272030,
      type="vendor",
      faction="Alliance",
      zone="Dun Morogh",
      worldmap="469:9826:3318"
    },
    items={
      {decorID=4157, source={type="vendor", itemID=248101, currency="1000000", currencytype="money"}, colors={"Dark Gray","Gray","Tan"}, budgetCost=1, size="Tiny"},
      {decorID=25666, source={type="vendor", itemID=280337}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25672, source={type="vendor", itemID=280339}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25673, source={type="vendor", itemID=280341}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25674, source={type="vendor", itemID=280343}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25675, source={type="vendor", itemID=280335, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=273402,
      type="vendor",
      faction="Horde",
      zone="Tirisfal Glades",
      worldmap="90:6848:0793"
    },
    items={
      {decorID=26009, source={type="vendor", itemID=282051, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26010, source={type="vendor", itemID=282081, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26011, source={type="vendor", itemID=282192}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26012, source={type="vendor", itemID=282194}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26016, source={type="vendor", itemID=282196}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26018, source={type="vendor", itemID=282090, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26019, source={type="vendor", itemID=282077, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26020, source={type="vendor", itemID=282086, currency="2500000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26050, source={type="vendor", itemID=282072, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26051, source={type="vendor", itemID=282083, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26052, source={type="vendor", itemID=282198}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26053, source={type="vendor", itemID=282200}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26054, source={type="vendor", itemID=282289}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26880, source={type="vendor", itemID=282213}, budgetCost=5, size="Large"},
      {decorID=26881, source={type="vendor", itemID=282202}, budgetCost=5, size="Large"},
      {decorID=26882, source={type="vendor", itemID=282092, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26883, source={type="vendor", itemID=282206}, budgetCost=3, size="Medium"},
      {decorID=26884, source={type="vendor", itemID=282208}, budgetCost=5, size="Medium"},
      {decorID=26885, source={type="vendor", itemID=282204}, budgetCost=5, size="Large"},
      {decorID=26886, source={type="vendor", itemID=282095, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26887, source={type="vendor", itemID=282098, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26888, source={type="vendor", itemID=282100, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26889, source={type="vendor", itemID=282075, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=273403,
      type="vendor",
      faction="Alliance",
      zone="Elwynn Forest",
      worldmap="84:7460:9561"
    },
    items={
      {decorID=26009, source={type="vendor", itemID=282051, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26010, source={type="vendor", itemID=282081, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26011, source={type="vendor", itemID=282192}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26012, source={type="vendor", itemID=282194}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26016, source={type="vendor", itemID=282196}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26018, source={type="vendor", itemID=282090, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26019, source={type="vendor", itemID=282077, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26020, source={type="vendor", itemID=282086, currency="2500000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26050, source={type="vendor", itemID=282072, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26051, source={type="vendor", itemID=282083, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26052, source={type="vendor", itemID=282198}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26053, source={type="vendor", itemID=282200}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26054, source={type="vendor", itemID=282289}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26880, source={type="vendor", itemID=282213}, budgetCost=5, size="Large"},
      {decorID=26881, source={type="vendor", itemID=282202}, budgetCost=5, size="Large"},
      {decorID=26882, source={type="vendor", itemID=282092, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26883, source={type="vendor", itemID=282206}, budgetCost=3, size="Medium"},
      {decorID=26884, source={type="vendor", itemID=282208}, budgetCost=5, size="Medium"},
      {decorID=26885, source={type="vendor", itemID=282204}, budgetCost=5, size="Large"},
      {decorID=26886, source={type="vendor", itemID=282095, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=26887, source={type="vendor", itemID=282098, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26888, source={type="vendor", itemID=282100, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=26889, source={type="vendor", itemID=282075, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=277026,
      type="vendor",
      faction="Alliance",
      zone="Ironforge",
      worldmap="87:3300:6800"
    },
    items={
      {decorID=4157, source={type="vendor", itemID=248101, currency="1000000", currencytype="money"}, colors={"Dark Gray","Gray","Tan"}, budgetCost=1, size="Tiny"},
      {decorID=25666, source={type="vendor", itemID=280337}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25672, source={type="vendor", itemID=280339}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25673, source={type="vendor", itemID=280341}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25674, source={type="vendor", itemID=280343}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=25675, source={type="vendor", itemID=280335, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=3, size="Medium"},
      {decorID=31574, source={type="vendor", itemID=287093, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Tiny"},
    }
  },

  {
    source={
      id=277026,
      type="vendor",
      faction="Alliance",
      zone="Gates of Ironforge",
      worldmap="87:3300:6800"
    },
    items={
      {decorID=17297, source={type="vendor", itemID=265635}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=17298, source={type="vendor", itemID=265636, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=17299, source={type="vendor", itemID=265637}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=31353, source={type="vendor", itemID=287995, currency="1000000", currencytype="money"}, dyeable=true, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=31434, source={type="vendor", itemID=287997, currency="2000000", currencytype="money"}, budgetCost=3, size="Medium"},
      {decorID=31570, source={type="vendor", itemID=288000}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=31580, source={type="vendor", itemID=288063}, budgetCost=1, size="Small"},
      {decorID=31581, source={type="vendor", itemID=288003, currency="2000000", currencytype="money"}, budgetCost=3, size="Medium"},
      {decorID=31582, source={type="vendor", itemID=288005, currency="2000000", currencytype="money"}, budgetCost=1, size="Small"},
      {decorID=31583, source={type="vendor", itemID=288007}, budgetCost=1, size="Tiny"},
      {decorID=31584, source={type="vendor", itemID=288499, currency="1000000", currencytype="money"}, budgetCost=1, size="Small"},
      {decorID=31618, source={type="vendor", itemID=288010}, budgetCost=1, size="Small"},
      {decorID=31619, source={type="vendor", itemID=288012}, budgetCost=1, size="Small"},
      {decorID=31620, source={type="vendor", itemID=288014, currency="2000000", currencytype="money"}, budgetCost=1, size="Small"},
      {decorID=31621, source={type="vendor", itemID=288017}, budgetCost=1, size="Small"},
      {decorID=31622, source={type="vendor", itemID=288019, currency="2000000", currencytype="money"}, budgetCost=1, size="Small"},
      {decorID=31623, source={type="vendor", itemID=288042}, budgetCost=3, size="Medium"},
      {decorID=31624, source={type="vendor", itemID=288046}, budgetCost=1, size="Small"},
      {decorID=31625, source={type="vendor", itemID=288048}, budgetCost=3, size="Medium"},
      {decorID=31626, source={type="vendor", itemID=288050}, budgetCost=3, size="Medium"},
      {decorID=31627, source={type="vendor", itemID=288044}, budgetCost=3, size="Medium"},
      {decorID=31824, source={type="vendor", itemID=288055}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=31825, source={type="vendor", itemID=288057}, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=31826, source={type="vendor", itemID=288059}, expansion="Midnight", budgetCost=1, size="Tiny"},
    }
  },

}
