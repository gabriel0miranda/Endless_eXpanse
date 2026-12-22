-- Sistemas estelares.
--
-- mapX/mapY: posição no mapa da galáxia (ver data/galaxy.lua). O núcleo fica
-- em (0, 0) e o leste aponta para +x. Os sistemas atuais ficam no braço dos
-- Noobi, que segue para o leste até Breath e se aproxima do núcleo.
local NORTH = {x=0,y=-12000}
local SOUTH = {x=0,y=12000}
local WEST = {x=-12000,y=0}
local EAST = {x=12000,y=0}

return {
  [1] = {
    name         = "Eagle's Nest",
    mapX         = -683,
    mapY         = 674,
    starX        = 0,
    starY        = 0,
    starMass     = 65000,
    starColor    = {1,1,1},
    asteroidCount= 30,
    population = {
      weights = {
        Miner = 2,
        Pirate = 0.1,
      },
      categoryWeights = {
        faction = {Pacifists = 1},

      },
      variance = 20,
    },
    asteroidOres = {
      {item="Silicon", min=0, max=4},
    {item="Iron Ore", min=0, max=10},
    {item="Silver Ore", min=0, max=6},
    {item="Gold Ore", min=0, max=1},
    },
    landables    = {
      "Trading Station",
      "Mining Depot",
      "Merle's Refuge",
    },
    wormholes    = {
      { name = "To Softsky", x=EAST.x, y=EAST.y, toSystem = 2},
    },
  },

  [2] = {
    name         = "Softsky",
    mapX         = -497,
    mapY         = 726,
    starX        = 0,
    starY        = 0,
    starMass     = 80000,
    starColor    = {1,1,1},
    asteroidCount= 50,
    population = {
      weights = {
      },
      categoryWeights = {
        aggressive = 0,
        faction = {Pacifists = 1}
      },
      variance = 20,
    },
    asteroidOres = {
      {item="Silicon", min=0, max=4},
      {item="Sulfur", min=1, max=5},
      {item="Iron Ore", min=0, max=3},
    },
    landables    = {
      "Shipyard",
      "Mother's Heart",
      "Metal Refinery",
      "Trading Station",
    },
    wormholes    = {
      { name = "To Eagle's Nest", x=WEST.x, y=WEST.y, toSystem = 1},
      { name = "To The Wall", x=EAST.x, y=EAST.y, toSystem = 3},
    },
  },

  [3] = {
    name         = "The Wall",
    mapX         = -305,
    mapY         = 740,
    starX        = -3000,
    starY        = 0,
    starMass     = 30000,
    starColor    = {1,1,1},
    population = {
      weights = {
        ["Noobi Flagship"] = 0.3,
      },
      categoryWeights = {
        faction = { ["Noobi Empire"] = 1.5 },
      },
      variance = 20,
    },
    asteroidCount= 5,
    asteroidOres = {
      {item="Silicon", min=0, max=4},
      {item="Iron Ore", min=0, max=6},
    },
    landables    = {
      "Golden Fortress",
    },
    wormholes    = {
      { name = "To Softsky", x=WEST.x, y=WEST.y, toSystem = 2},
      { name = "To Flag's Peak", x=EAST.x, y=EAST.y, toSystem = 4},
    },
  },

  [4] = {
    name         = "Flag's Peak",
    mapX         = -126,
    mapY         = 714,
    starX        = 6000,
    starY        = -3000,
    starMass     = 30000,
    starColor    = {1,0.2,0.1},
    population = {
      weights = {
        ["Pirate"] = 1.5
      },
      categoryWeights = {
        faction = { ["Ballestra"] = 1.5 , ["Fluturian"] = 2 },
      },
      variance = 50,
    },
    asteroidCount=22,
    asteroidOres = {
      {item="Silicon", min=0, max=4},
      {item="Phosphorus", min=0, max=3},
      {item="Titanium Ore", min=0, max=4},
      {item="Carbon", min=3,max=10},
      {item="Debris", min=4, max=10},
    },
    landables    = {
      "Iron Ball",
      "Flutura",
      "Solar Power Station",
    },
    wormholes    = {
      { name = "To The Wall", x=WEST.x, y=WEST.y, toSystem = 3},
      { name = "To Passage", x=EAST.x, y=EAST.y, toSystem = 5},
      --{ name = "To Bone Zone", x=NORTH.x, y=NORTH.y, toSystem = 7},
      --{ name = "To Lockdown", x=SOUTH.x, y=SOUTH.y, toSystem = 8},
    },
  },

  [5] = {
    name         = "Passage",
    mapX         = 32,
    mapY         = 654,
    starX        = 2000,
    starY        = 2000,
    starMass     = 80000,
    starColor    = {1,0.8,0.2,1},
    population = {
      weights = {
        ["Pirate"] = 0,
        ["Taxi"] = 2.2,
      },
      categoryWeights = {
        faction = { ["Ballestra"] = 0.5, ["Bhikku"] = 1.0, ["Lilian"] = 1.5},
      },
      variance = 50,
    },
    asteroidCount=42,
    asteroidOres = {
      {item="Silicon", min=0, max=4},
      {item="Phosphorus", min=0, max=3},
      {item="Titanium Ore", min=2, max=11},
      {item="Carbon", min=4,max=15},
      {item="Iron Ore", min=4, max=10},
      {item="Water", min=3, max=8},
    },
    landables    = {
      "Lilium",
    },
    wormholes    = {
      { name = "To Flag's Peak", x=WEST.x, y=WEST.y, toSystem = 4},
      { name = "To Breath", x=EAST.x, y=EAST.y, toSystem = 6},
    },
  },
  [6] ={
    name         = "Breath",
    -- A leste de Passage, no braço dos Noobi, a caminho do núcleo
    mapX         = 215,
    mapY         = 517,
    starX        = 0,
    starY        = 0,
    starMass     = 70000,
    starColor    = {1,0.8,0.2,1},
    population = {
      weights = {
        ["Hauler"] = 2.2,
      },
      categoryWeights = {
        faction = { ["Ballestra"] = 0.2, ["Bhikku"] = 1.5},
      },
      variance = 20,
    },
    asteroidCount=60,
    asteroidOres = {
      {item="Silicon", min=0, max=4},
      {item="Carbon", min=4,max=15},
      {item="Water", min=3, max=8},
      {item="Silver Ore", min=4, max=8},
      {item="Gold Ore", min=1, max=3},
    },
    landables    = {
      "Mini",
      "Moni",
      "Muni",
    },
    wormholes    = {
      { name = "To Passage", x=WEST.x, y=WEST.y, toSystem = 5},
      { name = "To Song", x=NORTH.x, y=NORTH.y, toSystem = 8},
      -- Bee Hive (sistema 9) ainda não existe; descomentar quando for criado
      --{ name = "To Bee Hive", x=SOUTH.x, y=SOUTH.y, toSystem = 9},
      { name = "To The Eye", x=EAST.x, y=EAST.y, toSystem = 7},
    },
  },
  -- O Olho: o sistema mais próximo do núcleo, onde surgiram os Bhikkhus.
  -- O id 7 é usado em data/starts.lua (known_systems do Peregrino Perdido) e
  -- em data/missions.lua (missão "Chegar ao Olho").
  [7] = {
    name         = "The Eye",
    mapX         = 42,
    mapY         = -28,
    starX        = 0,
    starY        = 0,
    starMass     = 80000,
    starColor    = {1,1,1,1},
    population = {
      weights = {}, categoryWeights = { faction = { ["Bhikku"] = 2 } },
      variance = 20,
    },
    asteroidCount= 0,
    asteroidOres = {},
    landables    = {
      "Sangha",
    },
    wormholes    = {
      { name = "To Breath", x=WEST.x, y=WEST.y, toSystem = 6},
    },
  },
  [8] = {
    name         = "Song",
    -- Ao norte de Breath, seguindo o braço para o núcleo
    mapX         = 346,
    mapY         = 288,
    starX        = 1000,
    starY        = 3000,
    starMass     = 80000,
    starColor    = {0.9,0.3,0.1,1},
    population = {
      weights = {},
      categoryWeights = {
        faction = { ["Bhikku"] = 2.5, ["Sing"] = 1},
      },
      variance = 20,
    },
    asteroidCount= 5,
    asteroidOres = {
      {item="Carbon", min=3,max=10},
      {item="Debris", min=4, max=10},
      {item="Water", min=2, max=15},
    },
    landables    = {
      "Sing",
    },
    wormholes    = {
      { name = "To Breath", x=SOUTH.x, y=SOUTH.y, toSystem = 6},
    },
  },
}

