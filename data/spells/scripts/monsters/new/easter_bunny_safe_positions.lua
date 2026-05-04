local ROOM_AREA = {fromX = 3531, toX = 3561, fromY = 209, toY = 232, z = 6}

local CONSTANTS = {
    KILL_EFFECT = CONST_ME_MORTAREA,
    FIRE_EFFECT = CONST_ME_FIREAREA,
    SAFE_EFFECT = CONST_ME_YELLOW_RINGS,
    DAMAGE_DELAY = 2000,
    DAMAGE_CHECK_DELAY = 600,
    WAVE_DELAY_STEP = 20
}

-- Define hardcoded safe positions
local SAFE_POSITIONS = {
    ["3544:213:6"] = true,
    ["3539:215:6"] = true,
    ["3545:216:6"] = true,
    ["3551:215:6"] = true,
    ["3540:221:6"] = true,
    ["3548:220:6"] = true,
    ["3552:222:6"] = true,
    ["3539:226:6"] = true,
    ["3544:226:6"] = true
}

local function sendFireWave(area, delayStep, effect)
    local delay = 0
    for x = area.fromX, area.toX do
        for y = area.fromY, area.toY do
            local pos = {x = x, y = y, z = area.z}
            addEvent(function()
                doSendMagicEffect(pos, effect)
            end, delay)
            delay = delay + delayStep
        end
    end
end

local function isInSafe(pos)
    return SAFE_POSITIONS[pos.x .. ":" .. pos.y .. ":" .. pos.z] or false
end

local function showSafeEffects()
    for key, _ in pairs(SAFE_POSITIONS) do
        local x, y, z = key:match("(%d+):(%d+):(%d+)")
        if x and y and z then
            local pos = {x = tonumber(x), y = tonumber(y), z = tonumber(z)}
            doSendMagicEffect(pos, 55)
            doSendMagicEffect(pos, 444)
        end
    end
end

function onCastSpell(cid, var)
    if not isCreature(cid) then return false end

    local centerPos = {
        x = math.floor((ROOM_AREA.fromX + ROOM_AREA.toX) / 2),
        y = math.floor((ROOM_AREA.fromY + ROOM_AREA.toY) / 2),
        z = ROOM_AREA.z
    }

    -- Step 1: Show safe effects
    showSafeEffects()

    -- Step 2: Send fire wave
    addEvent(function()
        sendFireWave(ROOM_AREA, CONSTANTS.WAVE_DELAY_STEP, CONSTANTS.FIRE_EFFECT)

        -- Step 3: Damage check after delay
        addEvent(function()
            local spectators = getSpectators(centerPos, ROOM_AREA.toX - ROOM_AREA.fromX, ROOM_AREA.toY - ROOM_AREA.fromY, false)
            for _, pid in ipairs(spectators or {}) do
                if isPlayer(pid) and isCreature(pid) then
                    local pos = getCreaturePosition(pid)
                    if not isInSafe(pos) then
                        doSendMagicEffect(pos, CONSTANTS.KILL_EFFECT)
                        local hp = getCreatureHealth(pid)
                        if hp and hp > 1 then
                            doCreatureAddHealth(pid, -hp)
                        end
                    end
                end
            end
        end, CONSTANTS.DAMAGE_CHECK_DELAY)

    end, CONSTANTS.DAMAGE_DELAY)

    return true
end
