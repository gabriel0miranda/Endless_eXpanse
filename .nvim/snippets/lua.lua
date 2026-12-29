-- Snippets do LuaSnip para os arquivos de data/.
--
-- Cada snippet só aparece no arquivo de dados a que pertence (ver `em`). As
-- listas de escolha (itens, indústrias, naves, perfis, facções, sistemas) são
-- lidas dos próprios arquivos de data/ no momento da expansão, então entradas
-- novas aparecem sem recarregar nada. Os arquivos são lidos do disco: salve o
-- arquivo antes de usar uma entrada que acabou de criar nele.
--
-- Uso e teclas: ver .nvim/README.md.

local SEM_DADOS = "?"

-- Raiz do projeto: a pasta com conf.lua acima do buffer atual.
local function raiz()
  return vim.fs.root(0, "conf.lua") or vim.fs.root(vim.fn.getcwd(), "conf.lua")
end

-- Lê data/<nome>.lua; devolve {} se o arquivo não existir ou tiver erro.
local function dados(nome)
  local r = raiz()
  if not r then return {} end
  local ok, t = pcall(dofile, r .. "/data/" .. nome .. ".lua")
  return (ok and type(t) == "table") and t or {}
end

local function chaves(nome)
  local lista = {}
  for k in pairs(dados(nome)) do
    if type(k) == "string" then lista[#lista + 1] = k end
  end
  table.sort(lista)
  return lista
end

-- Valores distintos de um campo das entradas de data/<nome>.lua.
local function valores(nome, campo, extras)
  local vistos, lista = {}, {}
  for _, v in ipairs(extras or {}) do
    if not vistos[v] then vistos[v] = true; lista[#lista + 1] = v end
  end
  for _, e in pairs(dados(nome)) do
    local v = type(e) == "table" and e[campo]
    if type(v) == "string" and not vistos[v] then vistos[v] = true; lista[#lista + 1] = v end
  end
  table.sort(lista)
  return lista
end

-- Sistemas em ordem de id: { {id=1, name="Eagle's Nest"}, ... }
local function sistemas()
  local lista = {}
  for id, sys in pairs(dados("systems")) do
    if type(id) == "number" then lista[#lista + 1] = { id = id, name = sys.name or tostring(id) } end
  end
  table.sort(lista, function(a, b) return a.id < b.id end)
  return lista
end

local function proximoSistema()
  local maior = 0
  for _, sys in ipairs(sistemas()) do maior = math.max(maior, sys.id) end
  return tostring(maior + 1)
end

-- Condição: o buffer é um dos arquivos data/<nome>.lua.
local function em(...)
  local nomes = { ... }
  local function cond()
    local arquivo = vim.api.nvim_buf_get_name(0)
    for _, n in ipairs(nomes) do
      if arquivo:match("data/" .. n .. "%.lua$") then return true end
    end
    return false
  end
  return { condition = cond, show_condition = cond }
end

-- Campo de escolha com as opções de `lista()` (cada opção vira o texto
-- `antes .. opção .. depois`). A última opção é livre, para um valor novo.
local function escolha(pos, lista, antes, depois)
  antes, depois = antes or "", depois or ""
  return d(pos, function()
    local opcoes = {}
    for _, v in ipairs(lista()) do opcoes[#opcoes + 1] = t(antes .. v .. depois) end
    opcoes[#opcoes + 1] = sn(nil, { t(antes), i(1, "novo"), t(depois) })
    return sn(nil, { c(1, opcoes) })
  end)
end

local function itens() return chaves("items") end
local function industrias() return chaves("industries") end
local function naves() return chaves("ships") end
local function armas() return chaves("weapons") end
local function perfis() return chaves("npc_profiles") end
local function faccoes() return valores("npc_profiles", "faction") end
local function landables() return chaves("landables") end
local function cenarios() return chaves("starts") end
local function raridades() return valores("items", "rarity", { "common", "uncommon", "rare" }) end
local function categorias() return valores("items", "category", { "good", "food", "trash" }) end
local function nomesSistemas()
  local lista = {}
  for _, sys in ipairs(sistemas()) do lista[#lista + 1] = sys.name end
  return lista
end
local function direcoes() return { "EAST", "WEST", "NORTH", "SOUTH" } end
local function botoes() return { "spaceport", "bar", "bank", "trade", "shipyard" } end

-- Id do sistema a partir do nome escolhido no nó `pos`.
local function idDoSistema(args)
  local nome = args[1][1]
  for _, sys in ipairs(sistemas()) do
    if '"' .. sys.name .. '"' == nome or sys.name == nome then return tostring(sys.id) end
  end
  return SEM_DADOS
end

local function textoEm(args) return args[1][1] end

return {
  ---------------------------------------------------------------------------
  -- data/systems.lua
  ---------------------------------------------------------------------------
  s({ trig = "sistema", desc = "Sistema estelar completo, com o próximo id livre" }, fmta([[
[<>] = {
  name         = "<>",
  mapX         = <>,
  mapY         = <>,
  starX        = 0,
  starY        = 0,
  starMass     = <>,
  starColor    = {<>},
  population = {
    weights = {<>},
    categoryWeights = {
      faction = { <> = <> },
    },
    variance = 20,
  },
  asteroidCount= <>,
  asteroidOres = {
    <>
  },
  landables    = {
    <>
  },
  wormholes    = {
    <>
  },
},]], {
    d(1, function() return sn(nil, { i(1, proximoSistema()) }) end),
    i(2, "Nome"),
    i(3, "0"), i(4, "0"),
    i(5, "70000"),
    i(6, "1,1,1,1"),
    i(7),
    escolha(8, faccoes, '["', '"]'), i(9, "1"),
    i(10, "30"),
    i(11, "-- minerio"),
    i(12, "-- \"Landable\","),
    i(13, "-- buraco"),
  }), em("systems")),

  s({ trig = "buraco", desc = "Buraco de minhoca para outro sistema" }, fmta([[
{ name = "To <>", x=<>.x, y=<>.y, toSystem = <>},]], {
    escolha(1, nomesSistemas),
    escolha(2, direcoes), rep(2),
    f(idDoSistema, { 1 }),
  }), em("systems")),

  s({ trig = "minerio", desc = "Minério dos asteroides (asteroidOres)" }, fmta([[
{item="<>", min=<>, max=<>},]], {
    escolha(1, itens), i(2, "0"), i(3, "5"),
  }), em("systems")),

  s({ trig = "peso", desc = "Peso de um perfil de NPC (population.weights)" }, fmta([[
["<>"] = <>,]], {
    escolha(1, perfis), i(2, "1"),
  }), em("systems")),

  s({ trig = "faccao", desc = "Peso de uma facção (categoryWeights.faction)" }, fmta([[
["<>"] = <>,]], {
    escolha(1, faccoes), i(2, "1"),
  }), em("systems")),

  s({ trig = "lugar", desc = "Landable na lista do sistema" }, fmta([[
"<>",]], {
    escolha(1, landables),
  }), em("systems")),

  ---------------------------------------------------------------------------
  -- data/landables.lua
  ---------------------------------------------------------------------------
  s({ trig = "planeta", desc = "Planeta com porto, bar, banco e mercado" }, fmta([[
["<>"] = {
  name = "<>",
  description = "<>",
  orbitRadius = <>,
  orbitAngle  = <>,
  orbitSpeed  = <>,
  radius = <>,
  type = "planet",
  color = {<>},
  buttons = {
    spaceport = { description = "<>" },
    bar       = { description = "<>" },
    bank      = { description = "<>" },
    trade     = {},
  },
  market = {
    capacity = <>,
    industries = { <> },  -- data/industries.lua
    stock = {},
  },
},]], {
    i(1, "Chave"), i(2, "Nome"), i(3, "Descrição."),
    i(4, "2000"), i(5, "1"), i(6, "0.01"), i(7, "300"),
    i(8, "0.5,0.5,0.5,1"),
    i(9, "Porto."), i(10, "Bar."), i(11, "Banco."),
    i(12, "20000"), i(13),
  }), em("landables")),

  s({ trig = "estacao", desc = "Estação com doca, comércio e mercado" }, fmta([[
["<>"] = {
  name = "<>",
  description = "<>",
  orbitRadius = <>,
  orbitAngle  = <>,
  orbitSpeed  = <>,
  radius = <>,
  type = "station",
  color = {<>},
  buttons = {
    spaceport = { description = "<>" },
    trade     = { description = "<>" },
  },
  market = {
    capacity = <>,
    industries = { <> },  -- data/industries.lua
    stock = {},
  },
},]], {
    i(1, "Chave"), i(2, "Nome"), i(3, "Descrição."),
    i(4, "1500"), i(5, "1"), i(6, "0.03"), i(7, "150"),
    i(8, "0.5,0.5,0.5,1"),
    i(9, "Doca."), i(10, "Comércio."),
    i(11, "20000"), i(12),
  }), em("landables")),

  s({ trig = "botao", desc = "Botão do landable (spaceport, bar, bank, trade, shipyard)" }, fmta([[
<> = { description = "<>" },]], {
    escolha(1, botoes), i(2, "Descrição."),
  }), em("landables")),

  s({ trig = "industria", desc = "Indústria no mercado do landable" }, fmta([[
["<>"] = <>,]], {
    escolha(1, industrias), i(2, "1"),
  }), em("landables")),

  s({ trig = "estaleiro", desc = "Botão e estoque do estaleiro (shipyard)" }, fmta([[
shipyard = {
  stock = {
    "<>",<>
  },
},]], {
    escolha(1, naves), i(2),
  }), em("landables")),

  s({ trig = "nave", desc = "Nave no estoque do estaleiro" }, fmta([[
"<>",]], {
    escolha(1, naves),
  }), em("landables")),

  s({ trig = "sortimento", desc = "Sortimento sorteado do mercado (assortment)" }, fmta([[
assortment = { count = <>, min = <>, max = <>, days = <>, exclude = { trash = true } },]], {
    i(1, "6"), i(2, "150"), i(3, "200"), i(4, "7"),
  }), em("landables")),

  ---------------------------------------------------------------------------
  -- data/items.lua
  ---------------------------------------------------------------------------
  s({ trig = "item", desc = "Item de mercado" }, fmta([[
["<>"] = {
name = "<>",
rarity = "<>",
category = "<>",
volume = <>,
color = {<>},
basePrice = <>,
},]], {
    i(1, "Chave"), i(2, "Nome"),
    escolha(3, raridades), escolha(4, categorias),
    i(5, "1"), i(6, "1, 1, 1"), i(7, "10"),
  }), em("items")),

  ---------------------------------------------------------------------------
  -- data/industries.lua
  ---------------------------------------------------------------------------
  s({ trig = "industria", desc = "Indústria com insumos e produtos" }, fmta([[
["<>"] = {
  name    = "<>",
  inputs  = { <> },
  outputs = { <> },
},]], {
    i(1, "Chave"), i(2, "Nome"), i(3), i(4),
  }), em("industries")),

  -- Item com quantidade: insumos e produtos, estoque, carga inicial.
  s({ trig = "insumo", desc = "Item com quantidade: [\"Item\"] = n" }, fmta([[
["<>"] = <>,]], {
    escolha(1, itens), i(2, "1"),
  }), em("industries", "landables", "starts")),

  ---------------------------------------------------------------------------
  -- data/ships.lua
  ---------------------------------------------------------------------------
  s({ trig = "nave", desc = "Nave completa, com uma parte" }, fmta([[
["<>"] = {
  name    = "<>",
  price   = <>,
  cargo   = <>,
  bunks   = <>,  -- beliches para passageiros (data/missions.lua)
  movement = { linearAcceleration=<>, strafeAcceleration=<>, angularAcceleration=<>, linearDamping=<>, angularDampingFactor=<> },
  weapons = {[1] = "<>", [2] = "<>"},
  generatorPower = <>,
  shields     = {capacity=<>,cooldown=<>},
  hull        = <>,
  parts = {
    {
      points = {<>},
      color  = {<>},
    },
  },
},]], {
    i(1, "Chave"), rep(1), i(2, "5000"), i(3, "100"), i(4, "2"),
    i(5, "800"), i(6, "800"), i(7, "1200"), i(8, "0.8"), i(9, "0.9"),
    escolha(10, armas), escolha(11, armas),
    i(12, "40"), i(13, "150"), i(14, "3"), i(15, "250"),
    i(16, "0,-25, 50,0, 0,25"), i(17, "0.8, 0.8, 0.8, 1"),
  }), em("ships")),

  s({ trig = "parte", desc = "Parte (polígono) da nave" }, fmta([[
{
  points = {<>},
  color  = {<>},
},]], {
    i(1, "0,-10, 10,0, 0,10"), i(2, "0.8, 0.8, 0.8, 1"),
  }), em("ships")),

  s({ trig = "arma", desc = "Arma num slot da nave" }, fmta([[
[<>] = "<>",]], {
    i(1, "1"), escolha(2, armas),
  }), em("ships", "starts")),

  ---------------------------------------------------------------------------
  -- data/npc_profiles.lua
  ---------------------------------------------------------------------------
  s({ trig = "perfil", desc = "Perfil de NPC" }, fmta([[
["<>"] = {
  name = "<>",
  description = "<>",
  ship = "<>",
  faction = "<>",
  aggressive = <>,
  baseDensity = <>,
},]], {
    i(1, "Chave"), i(2, "Nome"), i(3, "Descrição."),
    escolha(4, naves), escolha(5, faccoes),
    c(6, { t("false"), t("true") }),
    i(7, "0.0001"),
  }), em("npc_profiles")),

  ---------------------------------------------------------------------------
  -- data/triggers.lua
  ---------------------------------------------------------------------------
  s({ trig = "gatilho", desc = "Gatilho de mensagem (depart ou land)" }, fmta([[
["<>"] = {
  event = "<>",
  once = <>,
  conditions = { <> },
  speaker = "<>",
  text = "<>",
},]], {
    i(1, "chave"),
    c(2, { t("land"), t("depart") }),
    c(3, { t("true"), t("false") }),
    i(4),
    i(5, "Quem fala"), i(6, "Mensagem."),
  }), em("triggers")),

  s({ trig = "condicao", desc = "Condição do gatilho" }, {
    c(1, {
      sn(nil, { t('landable = "'), escolha(1, landables), t('", ') }),
      sn(nil, { t("system = "), i(1, "1"), t(", ") }),
      sn(nil, { t('start = "'), escolha(1, cenarios), t('", ') }),
      sn(nil, { t("chance = "), i(1, "0.5"), t(", ") }),
    }),
  }, em("triggers")),

  ---------------------------------------------------------------------------
  -- data/missions.lua
  ---------------------------------------------------------------------------
  s({ trig = "historia", desc = "Missão de história: chegar a um sistema" }, fmta([[
<> = {
  title     = "<>",
  text      = "<>",
  objective = "reach",
  system    = <>,  -- <>
  reward    = <>,
},]], {
    i(1, "chave"), i(2, "Título"), i(3, "Texto."),
    f(idDoSistema, { 4 }), escolha(4, nomesSistemas),
    i(5, "0"),
  }), em("missions")),
}
