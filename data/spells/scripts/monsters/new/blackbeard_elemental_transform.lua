local config = {
    roomCenter = {x = 225, y = 1138, z = 7},
    roomRadius = 20,
    proximityRange = 4,
    duration = 5000,
    storage = 679202,

    types = {
        fire = {
            value = 1,
            outfit = {lookType = 49},
            effect = CONST_ME_FIREAREA,
            damageEffect = CONST_ME_ENERGYHIT,
            label = "FIRE"
        },
        water = {
            value = 2,
            outfit = {lookType = 285},
            effect = CONST_ME_ICEAREA,
            damageEffect = CONST_ME_ENERGYHIT,
            label = "WATER"
        }
    },

    damage = {
        min = -120000,
        max = -160000,
        type = COMBAT_FIREDAMAGE
    }
}

function onCastSpell(cid, var)
    local players = getSpectators(config.roomCenter, config.roomRadius, config.roomRadius, false) or {}
    local types, positions, originalOutfits = {}, {}, {}

    -- Assign polarity
    for _, pid in ipairs(players) do
        if isPlayer(pid) and isCreature(pid) then
            local isFire = math.random(0, 1) == 1
            local element = isFire and "fire" or "water"
            local typeData = config.types[element]

            setPlayerStorageValue(pid, config.storage, typeData.value)
            originalOutfits[pid] = getCreatureOutfit(pid)
            doSetCreatureOutfit(pid, typeData.outfit, config.duration)
            doSendMagicEffect(getThingPos(pid), typeData.effect)
            doCreatureSay(pid, typeData.label, TALKTYPE_MONSTER)

            types[pid] = typeData.value
            positions[pid] = getThingPos(pid)
        end
    end

    -- Damage pairs of opposite types within range
    for i = 1, #players do
        local p1 = players[i]
        if isPlayer(p1) and isCreature(p1) then
            for j = i + 1, #players do
                local p2 = players[j]
                if isPlayer(p2) and isCreature(p2) then
                    local t1, t2 = types[p1], types[p2]
                    if t1 and t2 and t1 ~= t2 then
                        local pos1, pos2 = positions[p1], positions[p2]
                        if getDistanceBetween(pos1, pos2) <= config.proximityRange then
                            doSendMagicEffect(pos1, config.types.fire.damageEffect)
                            doSendMagicEffect(pos2, config.types.fire.damageEffect)
                            doTargetCombatHealth(cid, p1, config.damage.type, config.damage.min, config.damage.max, CONST_ME_FIREAREA)
                            doTargetCombatHealth(cid, p2, config.damage.type, config.damage.min, config.damage.max, CONST_ME_FIREAREA)
                        end
                    end
                end
            end
        end
    end

    -- Cleanup storage and restore outfits
    addEvent(function()
        for _, pid in ipairs(players) do
            if isPlayer(pid) and isCreature(pid) then
                setPlayerStorageValue(pid, config.storage, -1)
                if originalOutfits[pid] then
                    doSetCreatureOutfit(pid, originalOutfits[pid], 500) -- briefly reapply original outfit
                end
            end
        end
    end, config.duration)

    return true
end
