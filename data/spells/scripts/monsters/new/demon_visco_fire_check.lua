local config = {
    fromPos = {x = 2369, y = 42, z = 7}, -- Start
    toPos = {x = 2384, y = 64, z = 7},   -- End
    stepDelay = 100,                       -- Delay between each step (ms)
    projectileEffect = CONST_ANI_FIRE,
    hitEffect = CONST_ME_EXPLOSIONAREA,
    damage = -1                            -- -1 = instant kill
}

function onCastSpell(cid, var)
    local fromPos, toPos = config.fromPos, config.toPos
    local dx = (toPos.x > fromPos.x) and 1 or -1
    local dy = (toPos.y > fromPos.y) and 1 or (toPos.y < fromPos.y and -1 or 0)
    local steps = math.max(math.abs(toPos.x - fromPos.x), math.abs(toPos.y - fromPos.y))

    for i = 1, steps do
        addEvent(function()
            local pos = {
                x = fromPos.x + (dx * i),
                y = fromPos.y + (dy * i),
                z = fromPos.z
            }

            doSendMagicEffect(pos, config.hitEffect)
            local cid = getTopCreature(pos).uid
            if isPlayer(cid) then
                if config.damage == -1 then
                    doCreatureAddHealth(cid, -getCreatureHealth(cid))
                else
                    doCreatureAddHealth(cid, -config.damage)
                end
            end
        end, i * config.stepDelay)
    end

    doSendDistanceShoot(fromPos, toPos, config.projectileEffect)
    return true
end
