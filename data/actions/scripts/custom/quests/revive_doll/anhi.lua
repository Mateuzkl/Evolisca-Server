local playerPositions = {
    {x = 16388, y = 16679, z = 7},
    {x = 16388, y = 16680, z = 7},
    {x = 16388, y = 16681, z = 7},
    {x = 16388, y = 16682, z = 7}
}

local newPositions = {
    {x = 16415, y = 16491, z = 7},
    {x = 16422, y = 16491, z = 7},
    {x = 16414, y = 16497, z = 7},
    {x = 16422, y = 16497, z = 7}
}

local monsterSpawnPos = {x = 16419, y = 16494, z = 7}

local areaPosition = {
    from = {x = 16347, y = 16437, z = 7},
    to   = {x = 16679, y = 16620, z = 7}
}

local function isPlayerInArea(fromPos, toPos)
    for x = fromPos.x, toPos.x do
        for y = fromPos.y, toPos.y do
            local pos = {x = x, y = y, z = fromPos.z, stackpos = 253}
            local uid = getTopCreature(pos).uid
            if isPlayer(uid) then
                return true
            end
        end
    end
    return false
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayerInArea(areaPosition.from, areaPosition.to) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Someone is already doing the quest. Wait until they finish.")
        return false
    end

    local specs = getSpectators(monsterSpawnPos, 16, 16, false)
    if specs then
        for _, pid in ipairs(specs) do
            if isMonster(pid) then
                doRemoveCreature(pid)
            end
        end
    end

    local players = {}

    for i, pos in ipairs(playerPositions) do
        local creature = getTopCreature(pos)
        local pid = creature.uid

        if pid > 0 and isPlayer(pid) and isCreature(pid) then
            table.insert(players, pid)
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "All positions must be occupied by players.")
            return false
        end
    end

    local vocationCheck = {}
    for _, pid in ipairs(players) do
        local baseVoc = getBaseVocation(pid)
        if baseVoc > 0 then
            if vocationCheck[baseVoc] then
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Each player must have a unique base vocation (knight, paladin, sorcerer, druid).")
                return false
            else
                vocationCheck[baseVoc] = true
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Could not determine a player's vocation.")
            return false
        end
    end

    -- Final validation: Make sure all 4 vocations are present
    for i = 1, 4 do
        if not vocationCheck[i] then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You need one knight, one paladin, one sorcerer, and one druid to enter.")
            return false
        end
    end

    for i, pid in ipairs(players) do
        doTeleportThing(pid, newPositions[i], false)
        doSendMagicEffect(newPositions[i], CONST_ME_TELEPORT)
    end

    doCreateMonster("Insane Siren", monsterSpawnPos)
    return true
end
