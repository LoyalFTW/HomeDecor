local ADDON, NS = ...

NS.Data = NS.Data or {}
NS.Data.Vendors = NS.Data.Vendors or {}

NS.Data.Vendors["Classic"] = NS.Data.Vendors["Classic"] or {}

NS.Data.Vendors["Classic"]["Kalimdor"] = {
  {
    source={
      id=1465,
      type="vendor",
      faction="Alliance",
      zone="Thelsamar, Loch Modan",
      worldmap="48:3560:4900"
    },
    items={
      {decorID=2239, source={type="vendor", itemID=246422, currency="2850000", currencytype="money"}, requirements={quest={id=26868}}, colors={"Dark Gray","Gold","Light Brown"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=2483,
      type="vendor",
      faction="Neutral",
      zone="Nesingwary Expedition",
      worldmap="50:4380:2320"
    },
    items={
      {decorID=4841, source={type="vendor", itemID=248808, currency="4500000", currencytype="money"}, requirements={achievement={id=940}}, colors={"Dark Gray","Olive","Tan"}, budgetCost=3, size="Medium"},
    }
  },


  {
    source={
      id=50304,
      type="vendor",
      faction="Neutral",
      zone="Undercity, Orgrimmar",
      worldmap="85:5660:9020"
    },
    items={
      {decorID=923, source={type="vendor", itemID=245504, currency="1275000", currencytype="money"}, requirements={quest={id=27098}}, colors={"Black","Dark Gray"}, budgetCost=1, size="Small"},
      {decorID=924, source={type="vendor", itemID=245505, currency="850000", currencytype="money"}, requirements={quest={id=27098}}, colors={"Black","Dark Gray"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=50307,
      type="vendor",
      faction="Neutral",
      zone="Darnassus",
      worldmap="89:3716:4743"
    },
    items={
      {decorID=858, source={type="vendor", itemID=245518, currency="1500000", currencytype="money"}, requirements={quest={id=24675}}, colors={"Copper","Dark Brown"}, budgetCost=3, size="Medium"},
      {decorID=1794, source={type="vendor", itemID=245603, currency="3500000", currencytype="money"}, requirements={reputation={name="Gilneas", standing="Revered"}}, colors={"Black"}, budgetCost=3, size="Large"},
      {decorID=1796, source={type="vendor", itemID=245605, currency="3000000", currencytype="money"}, requirements={reputation={name="Gilneas", standing="Honored"}}, colors={"Dark Gray"}, budgetCost=1, size="Large"},
      {decorID=1829, source={type="vendor", itemID=245620, costs={{currency="500000", currencytype="money"},{currency="4500000", currencytype="money"}}}, requirements={quest={id=14402}}, colors={"Black","Dark Gray"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=50483,
      type="vendor",
      faction="Horde",
      zone="Thunder Bluff",
      worldmap="88:4660:5000"
    },
    items={
      {decorID=1281, source={type="vendor", itemID=243335, costs={{currency="2000000", currencytype="money"},{currency="1600000", currencytype="money"}}}, requirements={quest={id=26397}}, colors={"Copper","Light Brown","Navy Blue"}, budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=50488,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="85:5020:5840"
    },
    items={
      {decorID=9242, source={type="vendor", itemID=253168, costs={{currency="10000", currencytype="money"},{currency="9500", currencytype="money"},{currency="8000", currencytype="money"}}}, colors={"Dark Brown","Dark Gray","Teal"}, budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=68364,
      type="vendor",
      faction="Neutral",
      zone="Brawl'gar Arena",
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
      id=145695,
      type="vendor",
      faction="Neutral",
      zone="Brawl'gar Arena",
      worldmap="503:5084:2913"
    },
    items={
      {decorID=10913, source={type="vendor", itemID=255840, currency="80000000", currencytype="money"}, requirements={reputation={name="Brawl'gar Arena", standing="Rank 7"}}, colors={"Dark Brown","Olive","Tan"}, budgetCost=1, size="Small"},
      {decorID=12263, source={type="vendor", itemID=259071, currency="40000000", currencytype="money"}, requirements={reputation={name="Brawl'gar Arena", standing="Rank 5"}}, colors={"Dark Brown","Dark Gray","Gray"}, budgetCost=3, size="Large"},
      {decorID=14815, source={type="vendor", itemID=263026, currency="5000000", currencytype="money"}, requirements={reputation={name="Brawl'gar Arena", standing="Rank 2"}}, colors={"Dark Brown","Gray","Tan"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=216888,
      type="vendor",
      faction="Neutral",
      zone="Ruins of Gilneas",
      worldmap="218:6199:3672"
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
      id=224353,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="85:5303:8040"
    },
    items={
      {decorID=15411, source={type="vendor", itemID=264006}, requirements={achievement={id=42786}}, colors={"Dark Brown","Gold","Olive"}, expansion="Midnight", budgetCost=1, size="Small"},
    }
  },

  {
    source={
      id=252312,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="85:5284:8917"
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
      id=252520,
      type="vendor",
      faction="Neutral",
      zone="Teldrassil",
      worldmap="57:5520:8917"
    },
    items={
      {decorID=858, source={type="vendor", itemID=245518, currency="1500000", currencytype="money"}, requirements={quest={id=24675}}, colors={"Copper","Dark Brown"}, budgetCost=3, size="Medium"},
      {decorID=1794, source={type="vendor", itemID=245603, currency="3500000", currencytype="money"}, requirements={reputation={name="Gilneas", standing="Revered"}}, colors={"Black"}, budgetCost=3, size="Large"},
      {decorID=1796, source={type="vendor", itemID=245605, currency="3000000", currencytype="money"}, requirements={reputation={name="Gilneas", standing="Honored"}}, colors={"Dark Gray"}, budgetCost=1, size="Large"},
      {decorID=1829, source={type="vendor", itemID=245620, costs={{currency="500000", currencytype="money"},{currency="4500000", currencytype="money"}}}, requirements={quest={id=14402}}, colors={"Black","Dark Gray"}, budgetCost=5, size="Large"},
    }
  },

  {
    source={
      id=254606,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="85:3880:7193"
    },
    items={
      {decorID=3867, source={type="vendor", itemID=247727, currency="5000", currencytype=1792}, requirements={achievement={id=5223}}, colors={"Dark Purple","Light Purple","Silver"}, budgetCost=5, size="Huge"},
      {decorID=3880, source={type="vendor", itemID=247740, currency="2000", currencytype=1792}, requirements={achievement={id=6981}}, colors={"Dark Brown","Orange","Teal"}, budgetCost=1, size="Medium"},
      {decorID=3881, source={type="vendor", itemID=247741, currency="1000", currencytype=1792}, requirements={achievement={id=6981}}, colors={"Beige","Teal"}, budgetCost=1, size="Small"},
      {decorID=3885, source={type="vendor", itemID=247745, currency="1000", currencytype=1792}, requirements={achievement={id=229}}, colors={"Dark Gray","Deep Red","Tan"}, budgetCost=3, size="Medium"},
      {decorID=3887, source={type="vendor", itemID=247747, currency="800", currencytype=1792}, requirements={achievement={id=167}}, colors={"Brown","Copper","Deep Red"}, budgetCost=3, size="Medium"},
      {decorID=3890, source={type="vendor", itemID=247750, currency="2500", currencytype=1792}, requirements={achievement={id=40612}}, colors={"Brown","Crimson","Deep Red"}, budgetCost=3, size="Large"},
      {decorID=3893, source={type="vendor", itemID=247756, currency="1000", currencytype=1792}, requirements={achievement={id=1157}}, colors={"Dark Brown","Tan","White"}, budgetCost=3, size="Medium"},
      {decorID=3896, source={type="vendor", itemID=247759, currency="600", currencytype=1792}, requirements={achievement={id=1153}}, colors={"Dark Brown","Dark Gray","Deep Red"}, budgetCost=3, size="Large"},
      {decorID=3897, source={type="vendor", itemID=247760, currency="1200", currencytype=1792}, requirements={achievement={id=222}}, colors={"Dark Brown","Dark Gray","Deep Red"}, budgetCost=3, size="Large"},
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
      id=256119,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="85:5860:5033"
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
      id=256119,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="86:9987:1210"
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
      id=261262,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="85:4837:8115"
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
      {decorID=19688, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=268337, currency="50000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Cyan","Dark Gray","Tan"}, budgetCost=5, size="Huge", expansion="Midnight", verified=true},
      {decorID=19689, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=268338, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Dark Gray","Gray","Royal Blue"}, budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=19690, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=268339, currency="20000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Blue","Dark Gray","Tan"}, budgetCost=5, size="Large", expansion="Midnight", verified=true},
      {decorID=19691, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=268340, currency="50000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Dark Gray","Gray","Royal Blue"}, budgetCost=5, size="Large", expansion="Midnight", verified=true},
      {decorID=20166, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=268722, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Skyborne housing decor.", colors={"Cyan","Dark Gray","Tan"}, budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=27076, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=280554, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Forsaken Kingdom promotion.", budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=27077, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=280556, currency="5000000", currencytype="money"}, note="Replacement copy for owners of the Forsaken Kingdom promotion.", budgetCost=1, size="Small", expansion="Midnight", verified=true},
      {decorID=28350, source={type="vendor", name="Gabbi", zone="Orgrimmar", faction="Horde", worldmap="85:4830:8110", itemID=281107, currency="5000000", currencytype="money"}, requirements={achievement={id=63685}}, note="Replacement copy for players who earned the BlizzCon 2026 login reward.", budgetCost=1, size="Small", expansion="Midnight", verified=true},
    }
  },
  {
    source={
      id=101759,
      type="vendor",
      faction="Horde",
      zone="Orgrimmar",
      worldmap="85:5200:4160"
    },
    items={
      {decorID=31694, source={type="vendor", name="Kiatke", zone="Orgrimmar", faction="Horde", worldmap="85:5200:4160", itemID=287699, currency="60", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=3, size="Medium", expansion="Cataclysm", verified=true},
      {decorID=31695, source={type="vendor", name="Kiatke", zone="Orgrimmar", faction="Horde", worldmap="85:5200:4160", itemID=287690, currency="60", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=3, size="Medium", expansion="Cataclysm", verified=true},
      {decorID=31696, source={type="vendor", name="Kiatke", zone="Orgrimmar", faction="Horde", worldmap="85:5200:4160", itemID=287688, currency="60", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=3, size="Medium", expansion="Cataclysm", verified=true},
      {decorID=31693, source={type="vendor", name="Kiatke", zone="Orgrimmar", faction="Horde", worldmap="85:5200:4160", itemID=287701, currency="150", currencytype=1166}, note="Cataclysm Timewalking", budgetCost=5, size="Large", expansion="Mists of Pandaria", verified=true},
    }
  },
  {
    source={
      id=48258,
      type="vendor",
      faction="Alliance",
      zone="Felwood",
      worldmap="77:6160:2580"
    },
    items={
      {decorID=11301, source={type="vendor", name="Willard Harrington", zone="Felwood", faction="Alliance", worldmap="77:6160:2580", itemID=256903, currency="750000", currencytype="money"}, requirements={quest={id=28337}}, colors={"Black","Dark Brown","Dark Gray"}, budgetCost=1, size="Small", expansion="Cataclysm", verified=true},
    }
  },
  {
    source={
      id=234555,
      type="vendor",
      faction="Horde",
      zone="Orgrimmar",
      worldmap="85:5280:8300"
    },
    items={
      {decorID=31687, source={type="vendor", name="Bobadormu", zone="Orgrimmar", faction="Horde", worldmap="85:5280:8300", itemID=287665, currency="60", currencytype=1166}, note="Classic Timewalking", budgetCost=5, size="Large", verified=true},
      {decorID=31688, source={type="vendor", name="Bobadormu", zone="Orgrimmar", faction="Horde", worldmap="85:5280:8300", itemID=287662, currency="60", currencytype=1166}, note="Classic Timewalking", budgetCost=3, size="Medium", verified=true},
      {decorID=31690, source={type="vendor", name="Bobadormu", zone="Orgrimmar", faction="Horde", worldmap="85:5280:8300", itemID=287649, currency="150", currencytype=1166}, note="Classic Timewalking", budgetCost=5, size="Large", verified=true},
      {decorID=31691, source={type="vendor", name="Bobadormu", zone="Orgrimmar", faction="Horde", worldmap="85:5280:8300", itemID=287652, currency="60", currencytype=1166}, note="Classic Timewalking", budgetCost=1, size="Small", verified=true},
    }
  },

  {
    source={
      id=23995,
      type="vendor",
      faction="Neutral",
      zone="Dustwallow Marsh",
      worldmap="70:4193:7420"
    },
    items={
      {decorID=1674, source={type="vendor", itemID=244852, currency="2500000", currencytype="money"}, requirements={achievement={id=4405}}, colors={"Dark Brown","Dark Purple","Light Purple"}, budgetCost=3, size="Medium"},
    }
  },

  {
    source={
      id=50307,
      type="vendor",
      faction="Neutral",
      zone="Darnassus",
      worldmap="84:5627:1304"
    },
    items={
      {decorID=1794, source={type="vendor", itemID=245603, currency="3500000", currencytype="money"}, requirements={reputation={name="Gilneas", standing="Revered"}}, colors={"Black"}, budgetCost=3, size="Large"},
      {decorID=1796, source={type="vendor", itemID=245605, currency="3000000", currencytype="money"}, requirements={reputation={name="Gilneas", standing="Honored"}}, colors={"Dark Gray"}, budgetCost=1, size="Large"},
    }
  },

  {
    source={
      id=277030,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="85:5277:7750"
    },
    items={
      {decorID=17297, source={type="vendor", itemID=265635}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=17298, source={type="vendor", itemID=265636, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=17299, source={type="vendor", itemID=265637}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=31353, source={type="vendor", itemID=287995, currency="1000000", currencytype="money"}, dyeable=true, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=31434, source={type="vendor", itemID=287997, currency="2000000", currencytype="money"}, budgetCost=3, size="Medium"},
      {decorID=31570, source={type="vendor", itemID=288000}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=31574, source={type="vendor", itemID=287093, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Tiny"},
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

  {
    source={
      id=277030,
      type="vendor",
      faction="Neutral",
      zone="Orgrimmar",
      worldmap="1535:3533:0873"
    },
    items={
      {decorID=17297, source={type="vendor", itemID=265635}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=17298, source={type="vendor", itemID=265636, currency="5000000", currencytype="money"}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=17299, source={type="vendor", itemID=265637}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=31353, source={type="vendor", itemID=287995, currency="1000000", currencytype="money"}, dyeable=true, expansion="Midnight", budgetCost=1, size="Small"},
      {decorID=31434, source={type="vendor", itemID=287997, currency="2000000", currencytype="money"}, budgetCost=3, size="Medium"},
      {decorID=31570, source={type="vendor", itemID=288000}, expansion="Midnight", budgetCost=5, size="Large"},
      {decorID=31574, source={type="vendor", itemID=287093, currency="1000000", currencytype="money"}, expansion="Midnight", budgetCost=1, size="Tiny"},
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
