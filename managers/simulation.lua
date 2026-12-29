-- Relógio da simulação em passo fixo.
--
-- O mundo (sistemas de jogo + Box2D) sempre avança em passos de STEP segundos,
-- independente do FPS. O tempo real de cada frame entra num acumulador e vira
-- zero, um ou vários passos. Sem isso, um frame lento vira um único passo
-- longo, e o Box2D corta a velocidade das naves rápidas (máximo de 2 m, ou
-- 60 px, de deslocamento por passo).
local Simulation = {}

Simulation.STEP = 1 / 60

-- Frames mais longos que isso (engasgos, janela arrastada, breakpoint) deixam
-- o jogo mais lento em vez de rodar dezenas de passos de uma vez.
local MAX_FRAME_TIME = 0.1

-- Tolerância para o jitter do vsync: um frame de ~16,6 ms roda sempre um passo,
-- em vez de alternar entre zero e dois.
local SNAP = 0.002

-- Encaixe no vsync. Mesmo com vsync, o dt medido pelo LÖVE oscila (12 a 20 ms
-- num monitor de 60 Hz), embora os quadros sejam exibidos em múltiplos exatos
-- do período do monitor. Sem o encaixe, ~1 frame em 4 rodava 0 ou 2 passos, e
-- as naves rápidas pulavam na tela. Com o encaixe ligado, um dt a menos de
-- VSYNC_TOLERANCE de k passos conta como exatamente k passos. Só vale com
-- vsync ligado num monitor de ~60 Hz (Simulation.reset detecta).
local VSYNC_TOLERANCE = 0.005
Simulation.vsyncSnap = false

local accumulator = 0

local function detectVsyncSnap()
  if not (love and love.window and love.window.getMode) then return false end
  local ok, _, _, flags = pcall(love.window.getMode)
  if not ok or not flags then return false end
  local hz = flags.refreshrate or 0
  return (flags.vsync or 0) ~= 0 and hz >= 58 and hz <= 62
end

local function snapToVsync(dt)
  for k = 1, 4 do
    local target = k * Simulation.STEP
    if math.abs(dt - target) < VSYNC_TOLERANCE then return target end
  end
  return dt
end

-- Descarta o tempo acumulado; chamar ao entrar num estado que simula o mundo
function Simulation.reset()
  accumulator = 0
  Simulation.vsyncSnap = detectVsyncSnap()
end

-- Avança o mundo pelo tempo real `dt`, chamando step(STEP) a cada passo.
-- Se step devolver false, os passos restantes do frame são cancelados.
-- Os pulses de input (teclas de um frame só) valem apenas para o primeiro
-- passo do frame, para não disparar duas vezes. Devolve o número de passos.
function Simulation.advance(dt, step)
  if Simulation.vsyncSnap then dt = snapToVsync(dt) end
  accumulator = accumulator + math.min(dt, MAX_FRAME_TIME)

  local steps = 0
  local hiddenPulses
  while accumulator >= Simulation.STEP - SNAP do
    if steps == 1 then
      hiddenPulses = config.Input.hidePulses()
    end
    accumulator = accumulator - Simulation.STEP
    steps = steps + 1
    if step(Simulation.STEP) == false then break end
  end

  if hiddenPulses then
    config.Input.restorePulses(hiddenPulses)
  end
  return steps
end

return Simulation
