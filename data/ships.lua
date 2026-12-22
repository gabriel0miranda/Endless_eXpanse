return {
  ["PP-2340"] = {
    name = "PP-2340",
    price = 1500,
    cargo       = 100,
    bunks       = 4,  -- beliches para passageiros (data/missions.lua)
    movement    = { linearAcceleration=800, strafeAcceleration=800, angularAcceleration=1200, linearDamping=0.8, angularDampingFactor=0.9 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "Predator Missile", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 30,
    shields     = {capacity=100,cooldown=3},
    hull        = 200,
    parts = {
      {
        points = {0, -25, 50, 0, 0, 25},
        color  = {0.8, 0.8, 0.1, 1},
      },
    },
  },
  ["GHM-1"] = {
    name = "GHM-1",
    price = 1800,
    cargo       = 600,
    bunks       = 2,  -- beliches para passageiros (data/missions.lua)
    movement    = { linearAcceleration=800, strafeAcceleration=800, angularAcceleration=1200, linearDamping=0.8, angularDampingFactor=0.9 },
    weapons = {[1] = "Predator Missile", [2] = "Proximity Mine", [3] = "EMP"},
    generatorPower = 45,
    shields     = {capacity=180,cooldown=3},
    hull        = 150,
    parts = {
      {
        points = {0, -25, 50, -25, 100, 0, 50, 25, 0, 25},
        color  = {0.2, 0.8, 0.9, 1},
      },
    },
  },
  ["O-lopa LTV-1"] = {
    name = "O-lopa LTV-1",
    price = 2600,
    cargo       = 300,
    bunks       = 8,  -- beliches para passageiros (data/missions.lua)
    movement    = { linearAcceleration=1200, strafeAcceleration=900, angularAcceleration=1600, linearDamping=0.8, angularDampingFactor=0.9 },
    weapons = {[1] = "Vacuum Machinegun", [2] = "Proximity Mine"},
    generatorPower = 45,
    shields     = {capacity=220,cooldown=3},
    hull        = 150,
    parts = {
      {
        points = {-5, -25, 80, 0, -5, 25},
        color  = {0.7, 0.7, 0.5, 1},
      },
    },
  },
  ["GMT-1"] = {
    name = "GMT-1",
    price = 1400,
    cargo       = 500,
    bunks       = 2,  -- beliches para passageiros (data/missions.lua)
    movement    = { linearAcceleration=800, strafeAcceleration=800, angularAcceleration=1200, linearDamping=0.8, angularDampingFactor=0.9 },
    weapons = {[1] = "Mining Laser", [2] = "Predator Missile", [3] = "Proximity Mine"},
    generatorPower = 45,
    shields     = {capacity=180,cooldown=3},
    hull        = 250,
    parts = {
      {
        points = {0, -25, 50, -25, 100, 0, 50, 25, 0, 25},
        color  = {0.9, 0.3, 0.5, 1},
      },
    },
  },
  ["NN-Interceptor"] = {
    name        = "NN-Interceptor",
    price       = 15000,
    cargo       = 50,
    bunks       = 1,  -- beliches para passageiros (data/missions.lua)
    movement    = { linearAcceleration=1200, strafeAcceleration=800, angularAcceleration=1600, linearDamping=0.8, angularDampingFactor=0.8 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "Predator Missile", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 50,
    shields     = {capacity=250,cooldown=0.8},
    hull        = 350,
    parts = {
      {
        points = {50,0, 10,12, 0,20, -15,12, -25,0, -15,-12, 0,-20, 10,-12},
        color  = { 0.7, 0.8, 0.9, 1},
      },
      {
        points = {30,0, 10,6, 0,10, -10,6, -15,0, -10,-6, 0,-10, 10,-6},
        color  = { 0.3, 0.5, 0.7, 0.8 },
      },
    },
  },
  ["NN-Gunship"] = {
    name    = "NN-Gunship",
    price   = 40000,
    cargo   = 120,
    bunks       = 2,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=800, strafeAcceleration=500, angularAcceleration=1500, linearDamping=0.6, angularDampingFactor=0.8 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "Predator Missile", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 500,
    shields     = {capacity=400,cooldown=0.6},
    hull        = 450,
    parts = {
      {
        -- corpo principal: simplificado de 9 para 8 vértices
        points = {60,0, 20,10, 0,18, -30,10, -40,0, -30,-10, 0,-18, 20,-10},
        color  = { 0.6, 0.65, 0.7, 1},
      },
      {
        -- asa direita
        points = {0,18, 8,40, 0,45, -8,40},
        color  = { 0.8, 0.4, 0.2, 1},
      },
      {
        -- asa esquerda
        points = {0,-18, 8,-40, 0,-45, -8,-40},
        color  = { 0.8, 0.4, 0.2, 1},
      },
    },
  },
  ["NN-Dreadnought"] = {
    name    = "NN-Dreadnought",
    price   = 200000,
    cargo   = 2000,
    bunks       = 12,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=300, strafeAcceleration=200, angularAcceleration=300, linearDamping=0.5, angularDampingFactor=0.6 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "Predator Missile", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 4000,
    shields     = {capacity=1500,cooldown=5},
    hull         = 720,
    parts = {
      {
        -- corpo principal: simplificado de 10 para 8 vértices
        points = {80,0, 50,20, 0,30, -50,20, -60,0, -50,-20, 0,-30, 50,-20},
        color  = { 0.5, 0.55, 0.6, 1},
      },
      {
        -- ala direita
        points = {20,30, 30,55, 10,60, -10,55, -20,30, -10,30},
        color  = { 0.4, 0.45, 0.5, 1},
      },
      {
        -- ala esquerda
        points = {20,-30, 30,-55, 10,-60, -10,-55, -20,-30, -10,-30},
        color  = { 0.4, 0.45, 0.5, 1},
      },
      {
        -- nacele direita
        points = {50,20, 60,40, 45,45, 30,35, 30,20},
        color  = { 0.35, 0.4, 0.45, 1},
      },
      {
        -- nacele esquerda
        points = {50,-20, 60,-40, 45,-45, 30,-35, 30,-20},
        color  = { 0.35, 0.4, 0.45, 1},
      },
    },
  },
  ["BAL Gunship"] = {
    name    = "BAL Gunship",
    price   = 40000,
    cargo   = 120,
    bunks       = 2,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=800, strafeAcceleration=500, angularAcceleration=1500, linearDamping=0.6, angularDampingFactor=0.8 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "Predator Missile", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 1000,
    shields     = {capacity=400,cooldown=0.6},
    hull        = 450,
    parts = {
      {
        -- corpo principal: simplificado de 9 para 8 vértices
        points = {60,0, 20,10, 0,18, -30,10, -40,0, -30,-10, 0,-18, 20,-10},
        color  = { 0.8, 0.5, 0.1, 1 },
      },
      {
        -- asa direita
        points = {0,18, 8,40, 0,45, -8,40},
        color  = { 0.9, 0.3, 0.2, 1 },
      },
      {
        -- asa esquerda
        points = {0,-18, 8,-40, 0,-45, -8,-40},
        color  = { 0.9, 0.3, 0.2, 1 },
      },
    },
  },
  ["BS Ashura"] = {
    name    = "BS Ashura",
    price   = 40000,
    cargo   = 120,
    bunks       = 4,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=1200, strafeAcceleration=900, angularAcceleration=1500, linearDamping=0.6, angularDampingFactor=0.8 },
    weapons = {[1] = "Predator Missile", [2] = "Vacuum Machinegun", [3] = "Photon Cannon", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 1200,
    shields     = {capacity=600,cooldown=0.6},
    hull        = 550,
    parts = {
      {
        -- corpo principal: simplificado de 9 para 8 vértices
        points = {60,0, 20,10, 0,18, -30,10, -40,0, -30,-10, 0,-18, 20,-10},
        color  = { 0.8, 0.5, 0.1, 1 },
      },
      {
        -- asa direita
        points = {0,18, 8,40, 0,45, -8,40},
        color  = { 0.9, 0.3, 0.2, 1 },
      },
      {
        -- asa esquerda
        points = {0,-18, 8,-40, 0,-45, -8,-40},
        color  = { 0.9, 0.3, 0.2, 1 },
      },
    },
  },
  -- Cruzeiro fluturiano: uma O-lopa LTV-1 bem maior, clara, com faixas cinza
  -- nas laterais.
  ["YS LTV-101"] = {
    name    = "YS LTV-101",
    price   = 9000,
    cargo   = 600,
    bunks   = 30,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=350, strafeAcceleration=250, angularAcceleration=1200, linearDamping=0.8, angularDampingFactor=0.9 },
    weapons = {[1] = "Vacuum Machinegun", [2] = "Proximity Mine"},
    generatorPower = 60,
    shields     = {capacity=400,cooldown=3},
    hull        = 300,
    parts = {
      {
        -- casco: o triângulo da O-lopa, 1,8 vez maior
        points = {-10,-45, 145,0, -10,45},
        color  = { 0.95, 0.95, 0.85, 1 },
      },
      {
        -- faixa lateral esquerda
        points = {10,-36, 115,-5, 113,-1, 8,-31},
        color  = { 0.55, 0.55, 0.58, 1 },
      },
      {
        -- faixa lateral direita
        points = {10,36, 115,5, 113,1, 8,31},
        color  = { 0.55, 0.55, 0.58, 1 },
      },
    },
  },
  -- Hospitaleiro liriano: uma NN-Interceptor com a traseira um pouco maior,
  -- branca com detalhes vermelhos.
  ["LL Knight M"] = {
    name    = "LL Knight M",
    price   = 18000,
    cargo   = 80,
    bunks   = 4,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=1200, strafeAcceleration=800, angularAcceleration=1600, linearDamping=0.8, angularDampingFactor=0.8 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "EMP"},
    generatorPower = 60,
    shields     = {capacity=300,cooldown=0.8},
    hull        = 380,
    parts = {
      {
        -- casco
        points = {50,0, 15,15, -5,22, -22,20, -32,0, -22,-20, -5,-22, 15,-15},
        color  = { 0.95, 0.95, 0.95, 1 },
      },
      {
        -- cabine
        points = {30,0, 10,6, 0,10, -10,6, -15,0, -10,-6, 0,-10, 10,-6},
        color  = { 0.8, 0.1, 0.15, 1 },
      },
      {
        -- faixa traseira
        points = {-24,-15, -19,-17, -19,17, -24,15},
        color  = { 0.8, 0.1, 0.15, 1 },
      },
    },
  },
  -- Guarda liriano: cabeça de touro vista de frente, com dois chifres que
  -- servem de asas e apontam para a frente.
  ["LL Knight G"] = {
    name    = "LL Knight G",
    price   = 60000,
    cargo   = 150,
    bunks   = 2,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=450, strafeAcceleration=350, angularAcceleration=1200, linearDamping=0.6, angularDampingFactor=0.8 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "Predator Missile", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 600,
    shields     = {capacity=550,cooldown=0.8},
    hull        = 650,
    parts = {
      {
        -- cabeça
        points = {40,14, 20,26, -20,30, -35,18, -35,-18, -20,-30, 20,-26, 40,-14},
        color  = { 0.55, 0.2, 0.15, 1 },
      },
      {
        -- focinho
        points = {30,-12, 46,-8, 46,8, 30,12},
        color  = { 0.4, 0.12, 0.1, 1 },
      },
      {
        -- base do chifre direito
        points = {-30,20, -10,28, 0,46, -22,50},
        color  = { 0.9, 0.88, 0.8, 1 },
      },
      {
        -- ponta do chifre direito
        points = {-6,38, 40,34, 55,40, 6,50},
        color  = { 0.9, 0.88, 0.8, 1 },
      },
      {
        -- base do chifre esquerdo
        points = {-30,-20, -10,-28, 0,-46, -22,-50},
        color  = { 0.9, 0.88, 0.8, 1 },
      },
      {
        -- ponta do chifre esquerdo
        points = {-6,-38, 40,-34, 55,-40, 6,-50},
        color  = { 0.9, 0.88, 0.8, 1 },
      },
    },
  },
  -- Circo voador de Sing: octógono visto de cima, com fatias alternando
  -- branco, vermelho e amarelo e um mastro em cada vértice.
  ["Sing Circus Ship"] = {
    name    = "Sing Circus Ship",
    price   = 120000,
    cargo   = 1500,
    bunks   = 40,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=150, strafeAcceleration=120, angularAcceleration=400, linearDamping=0.5, angularDampingFactor=0.6 },
    weapons = {[1] = "Vacuum Machinegun", [2] = "EMP"},
    generatorPower = 300,
    shields     = {capacity=800,cooldown=4},
    hull        = 900,
    parts = {
      {
        -- fatia 1
        points = {0,0, 55,0, 39,39},
        color  = { 0.95, 0.95, 0.92, 1 },
      },
      {
        -- fatia 2
        points = {0,0, 39,39, 0,55},
        color  = { 0.85, 0.15, 0.15, 1 },
      },
      {
        -- fatia 3
        points = {0,0, 0,55, -39,39},
        color  = { 0.95, 0.8, 0.15, 1 },
      },
      {
        -- fatia 4
        points = {0,0, -39,39, -55,0},
        color  = { 0.95, 0.95, 0.92, 1 },
      },
      {
        -- fatia 5
        points = {0,0, -55,0, -39,-39},
        color  = { 0.85, 0.15, 0.15, 1 },
      },
      {
        -- fatia 6
        points = {0,0, -39,-39, 0,-55},
        color  = { 0.95, 0.8, 0.15, 1 },
      },
      {
        -- fatia 7
        points = {0,0, 0,-55, 39,-39},
        color  = { 0.95, 0.95, 0.92, 1 },
      },
      {
        -- fatia 8
        points = {0,0, 39,-39, 55,0},
        color  = { 0.85, 0.15, 0.15, 1 },
      },
      -- mastros nos vértices
      {
        points = {49,-6, 72,0, 49,6},
        color  = { 0.85, 0.15, 0.15, 1 },
      },
      {
        points = {39,30, 51,51, 30,39},
        color  = { 0.95, 0.8, 0.15, 1 },
      },
      {
        points = {6,49, 0,72, -6,49},
        color  = { 0.85, 0.15, 0.15, 1 },
      },
      {
        points = {-30,39, -51,51, -39,30},
        color  = { 0.95, 0.8, 0.15, 1 },
      },
      {
        points = {-49,6, -72,0, -49,-6},
        color  = { 0.85, 0.15, 0.15, 1 },
      },
      {
        points = {-39,-30, -51,-51, -30,-39},
        color  = { 0.95, 0.8, 0.15, 1 },
      },
      {
        points = {-6,-49, 0,-72, 6,-49},
        color  = { 0.85, 0.15, 0.15, 1 },
      },
      {
        points = {30,-39, 51,-51, 39,-30},
        color  = { 0.95, 0.8, 0.15, 1 },
      },
    },
  },
  -- Polícia da Diversão: a BS Ashura em azul e verde.
  ["Sing XF"] = {
    name    = "Sing XF",
    price   = 38000,
    cargo   = 120,
    bunks   = 4,  -- beliches para passageiros (data/missions.lua)
    movement = { linearAcceleration=1200, strafeAcceleration=900, angularAcceleration=1500, linearDamping=0.6, angularDampingFactor=0.8 },
    weapons = {[1] = "Photon Cannon", [2] = "Vacuum Machinegun", [3] = "Predator Missile", [4] = "Proximity Mine", [5] = "EMP"},
    generatorPower = 500,
    shields     = {capacity=500,cooldown=0.7},
    hull        = 480,
    parts = {
      {
        -- corpo principal
        points = {60,0, 20,10, 0,18, -30,10, -40,0, -30,-10, 0,-18, 20,-10},
        color  = { 0.15, 0.45, 0.85, 1 },
      },
      {
        -- asa direita
        points = {0,18, 8,40, 0,45, -8,40},
        color  = { 0.2, 0.75, 0.35, 1 },
      },
      {
        -- asa esquerda
        points = {0,-18, 8,-40, 0,-45, -8,-40},
        color  = { 0.2, 0.75, 0.35, 1 },
      },
    },
  },
}
