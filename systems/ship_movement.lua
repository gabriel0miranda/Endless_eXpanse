local ShipMovement = {}

-- ─────────────────────────────────────────
-- Intent API
-- Anything can write to ship.intent —
-- player input, autopilot, scripted events.
-- The physics step only reads from intent.
-- ─────────────────────────────────────────

-- Inércia de referência do giro manual (a da PP-2340, em volta do centro de
-- massa). Qualquer nave com angularAcceleration = 1200 em data/ships.lua
-- vira 180° em cerca de 1,3 s, como a PP-2340; o tamanho não pesa mais.
local REFERENCE_INERTIA = 338

-- Inércia em volta do centro de massa, o eixo em que a nave gira. O
-- getInertia do Box2D mede em volta da origem local, que fica longe do
-- centro nas naves desenhadas a partir de x = 0 (GHM-1, GMT-1).
local function centerInertia(body)
  local cx, cy = body:getLocalCenter()
  return body:getInertia() - body:getMass() * (cx * cx + cy * cy)
end

-- helpers
local function applyLinearDamping(body, mov)
  local vx, vy = body:getLinearVelocity()
  body:applyForce(-vx*mov.linearDamping, -vy*mov.linearDamping)
end
local function applyAngularDamping(body, mov, torqueActive)
  if torqueActive then return end
  local av = body:getAngularVelocity()
  if math.abs(av) < 0.01 then
    body:setAngularVelocity(0)
    return
  end
  -- Multiplica a velocidade por um fator < 1 a cada frame
  body:setAngularVelocity(av * mov.angularDampingFactor)
end

-- Returns a blank intent table (all neutral)
function ShipMovement.newIntent()
  return {
    thrust      = 0,    -- -1.0 to 1.0 (forward/back)
    strafe      = 0,    -- -1.0 to 1.0 (left/right)
    strafeV     = 0,    -- -1.0 to 1.0 (up/down)
    torque      = 0,    -- -1.0 to 1.0 (rotate left/right)
    dampLinear  = true, -- inertia dampeners on/off
    dampAngular = true, -- RCS on/off
    -- autopilot helpers (set by autonomous systems)
    targetAngle = nil,  -- if set, RCS steers toward this angle
    targetPos   = nil,  -- if set, autopilot flies toward {x, y}
  }
end

-- ─────────────────────────────────────────
-- Player input → intent
-- ─────────────────────────────────────────

local function applyPlayerInput(ship)
  local intent = ship.intent

  intent.thrust = (config.Input.state.ship_thrust and 1 or 0) + (config.Input.state.ship_brake and -1 or 0)
  intent.strafe = (config.Input.state.ship_strafe_right and -1 or 0) + (config.Input.state.ship_strafe_left and 1 or 0)
  intent.strafeV = (config.Input.state.ship_strafe_up and -1 or 0) + (config.Input.state.ship_strafe_down and 1 or 0)

  if config.Input.state.ship_rotate_left then
    intent.torque      = -1
    --intent.dampAngular = false
    intent.targetAngle = nil
  elseif config.Input.state.ship_rotate_right then
    intent.torque      = 1
    --intent.dampAngular = false
    intent.targetAngle = nil
  else
    intent.torque      = 0
  end

  intent.dampAngular = not config.Input.state.rcs_off
  intent.dampLinear = ship.inertiaDampeners and not config.Input.state.rcs_off
end

-- ─────────────────────────────────────────
-- Apply intent to ship
-- ─────────────────────────────────────────

local function applyIntent(ship, dt)
  local body   = ship.rigidbody.body
  local mov    = ship.movement
  local intent = ship.intent
  local angle  = body:getAngle()
  local mass   = body:getMass()

  -- Thrust (forward/back)
  if intent.thrust ~= 0 then
    body:applyForce(
      math.cos(angle) * intent.thrust * mov.linearAcceleration * mass,
      math.sin(angle) * intent.thrust * mov.linearAcceleration * mass
    )
  end

  -- 2. Strafe Lateral (Esquerda/Direita) - Relativo ao lado da nave
  if intent.strafe ~= 0 then
    -- Multiplicamos por -sin e cos para pegar o vetor perpendicular ao ângulo atual
    body:applyForce(
      -intent.strafe * mov.strafeAcceleration * mass,
      0
    )
  end

  -- 3. Strafe Vertical (Cima/Baixo)
  if intent.strafeV ~= 0 then
    body:applyForce(
      0,
      intent.strafeV * mov.strafeAcceleration * mass
    )
  end

  -- Rotation: steer toward targetAngle if set, otherwise use raw torque
  if intent.targetAngle ~= nil then
    local da = intent.targetAngle - angle
    -- Wrap to [-pi, pi]
    da = ((da + math.pi) % (2 * math.pi)) - math.pi

    local angularVel = body:getAngularVelocity()
    local inertia = body:getInertia()

    -- PD (ajuste se a nave ficar lenta/rápida demais)
    local P = 8.0 -- Força proporcional (quão rápido ela vira)
    local D = 2.5 -- Força derivativa (quão forte ela freia para não passar do alvo)

    local desiredTorque = (da * P - angularVel * D) * inertia

    local maxTorque = mov.angularAcceleration * inertia
    local appliedTorque = math.max(-maxTorque, math.min(maxTorque, desiredTorque))

    body:applyTorque(appliedTorque)
  elseif intent.torque ~= 0 then
    -- O torque cresce com a inércia, para `angularAcceleration` girar naves
    -- grandes e pequenas no mesmo ritmo. A inércia de referência é a da
    -- PP-2340, que mantém o giro de antes.
    local inertiaScale = centerInertia(body) / REFERENCE_INERTIA
    body:applyTorque(intent.torque * mov.angularAcceleration * inertiaScale)
  end

  -- Linear dampening (inertia dampeners)
  if intent.dampLinear then
    applyLinearDamping(body,mov)
  end

  -- Angular dampening (RCS)
  if intent.dampAngular then
    applyAngularDamping(body, mov, intent.torque ~= 0 or intent.targetAngle ~= nil)
  end
end

function ShipMovement.update(playerFlagShip, dt)
  if not playerFlagShip.intent then playerFlagShip.intent = ShipMovement.newIntent() end

  -- Player input writes to intent unless autopilot is active
  if playerFlagShip.autopilot and playerFlagShip.autopilot.active then
    config.AutopilotSystem.update(playerFlagShip,dt)
  else
    applyPlayerInput(playerFlagShip)
  end

  if playerFlagShip.rigidbody and playerFlagShip.rigidbody.body and not playerFlagShip.rigidbody.body:isDestroyed() then
    if not playerFlagShip.disabled then
      applyIntent(playerFlagShip, dt)
    end
  end

  for _, npc in ipairs(config.Entities.getByTag("npc")) do
    -- Nave destruída no passo anterior: o NpcAI remove o NPC logo depois,
    -- mas o corpo do Box2D já não existe
    local body = npc.ship.rigidbody and npc.ship.rigidbody.body
    if body and not body:isDestroyed() then
      if not npc.ship.intent then npc.ship.intent = ShipMovement.newIntent() end
      if not npc.ship.disabled then
        applyIntent(npc.ship, dt)
      end
    end
  end
end

return ShipMovement
