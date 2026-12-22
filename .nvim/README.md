# Snippets dos arquivos de dados

`.nvim/snippets/lua.lua` tem snippets do [LuaSnip](https://github.com/L3MON4D3/LuaSnip)
para escrever entradas em `data/`. Cada snippet só aparece no arquivo de
dados a que pertence. Os campos de escolha (itens, indústrias, naves,
perfis, facções, sistemas, landables) são lidos de `data/` na hora da
expansão: uma entrada nova vale assim que o arquivo dela for salvo.

## Teclas

As teclas valem no modo de inserção e de seleção, dentro de um snippet:

| Tecla    | Ação                                                 |
|----------|------------------------------------------------------|
| `Ctrl-l` | expande o snippet ou vai para o próximo campo        |
| `Ctrl-j` | volta para o campo anterior                          |
| `Ctrl-s` | abre a lista do campo de escolha                     |

Os snippets também aparecem no menu do nvim-cmp; `Enter` expande.

Todo campo de escolha tem uma última opção livre, para digitar um valor que
ainda não existe.

## Snippets

| Arquivo             | Gatilho      | Gera                                                           |
|---------------------|--------------|----------------------------------------------------------------|
| `systems.lua`       | `sistema`    | sistema completo, com o próximo id livre                       |
|                     | `buraco`     | buraco de minhoca; escolhe o sistema pelo nome e preenche o id |
|                     | `minerio`    | minério de `asteroidOres`                                      |
|                     | `peso`       | peso de perfil de NPC em `population.weights`                  |
|                     | `faccao`     | peso de facção em `categoryWeights.faction`                    |
|                     | `lugar`      | landable na lista do sistema                                   |
| `landables.lua`     | `planeta`    | planeta com porto, bar, banco e mercado                        |
|                     | `estacao`    | estação com doca, comércio e mercado                           |
|                     | `botao`      | botão (spaceport, bar, bank, trade, shipyard)                  |
|                     | `industria`  | indústria em `market.industries`                               |
|                     | `estaleiro`  | estoque do estaleiro (`shipyard`)                              |
|                     | `nave`       | nave no estoque do estaleiro                                   |
|                     | `sortimento` | sortimento sorteado do mercado (`assortment`)                  |
| `items.lua`         | `item`       | item, com raridade e categoria                                 |
| `industries.lua`    | `industria`  | indústria com `inputs` e `outputs`                             |
| `ships.lua`         | `nave`       | nave completa, com uma parte                                   |
|                     | `parte`      | polígono da nave                                               |
|                     | `arma`       | arma num slot                                                  |
| `npc_profiles.lua`  | `perfil`     | perfil de NPC                                                  |
| `triggers.lua`      | `gatilho`    | gatilho de mensagem                                            |
|                     | `condicao`   | condição do gatilho (landable, system, start, chance)          |
| `missions.lua`      | `historia`   | missão de história "chegar a um sistema"                       |
| vários              | `insumo`     | `["Item"] = n` (indústrias, estoque, carga inicial)            |

## Configuração do Neovim

O LuaSnip não carrega snippets de projeto sozinho. A configuração abaixo
carrega `.nvim/snippets` quando o Neovim abre ou muda de pasta para dentro
do projeto, e define as teclas da tabela acima:

```lua
local ls = require("luasnip")
ls.config.set_config({ update_events = "TextChanged,TextChangedI" })

vim.keymap.set({ "i", "s" }, "<C-l>", function()
  if ls.expand_or_jumpable() then ls.expand_or_jump() end
end)
vim.keymap.set({ "i", "s" }, "<C-j>", function()
  if ls.jumpable(-1) then ls.jump(-1) end
end)
vim.keymap.set({ "i", "s" }, "<C-s>", function()
  if ls.choice_active() then require("luasnip.extras.select_choice")() end
end)

local carregados = {}
local function carregarProjeto()
  local dir = vim.fs.root(vim.fn.getcwd(), ".nvim")
  local pasta = dir and (dir .. "/.nvim/snippets")
  if pasta and not carregados[pasta] and vim.fn.isdirectory(pasta) == 1 then
    carregados[pasta] = true
    require("luasnip.loaders.from_lua").lazy_load({ paths = { pasta } })
  end
end
carregarProjeto()
vim.api.nvim_create_autocmd("DirChanged", { callback = carregarProjeto })
```
