local playerPositions = {
    {x = 16498, y = 16484, z = 7},
    {x = 16497, y = 16484, z = 7},
    {x = 16496, y = 16484, z = 7},
    {x = 16495, y = 16484, z = 7}
}

local newPositions = {
    {x = 16644, y = 16512, z = 7},
    {x = 16644, y = 16512, z = 7},
    {x = 16644, y = 16512, z = 7},
    {x = 16644, y = 16512, z = 7}
}

local storageCheckList = {679213, 679214, 679215, 679216, 679217}

local function hasAnyStorage(cid, list)
    for _, storage in ipairs(list) do
        if getPlayerStorageValue(cid, storage) > 0 then
            return true
        end
    end
    return false
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local players, vocationCheck = {}, {}

    for i, pos in ipairs(playerPositions) do
        local creature = getTopCreature(pos).uid
        if creature > 0 and isPlayer(creature) then
            table.insert(players, creature)
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "All positions must be occupied by players.")
            return false
        end
    end

    for _, pid in ipairs(players) do
        local baseVoc = getBaseVocation(pid)
        if baseVoc < 1 or baseVoc > 4 then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Could not determine a player's vocation.")
            return false
        end
        if vocationCheck[baseVoc] then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Each player must have a unique base vocation.")
            return false
        end
        vocationCheck[baseVoc] = true

        if hasAnyStorage(pid, storageCheckList) then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "One or more players are not eligible to enter again.")
            return false
        end
    end

    for i, pid in ipairs(players) do
        doTeleportThing(pid, newPositions[i], false)
        doSendMagicEffect(newPositions[i], CONST_ME_TELEPORT)
    end

    return true
end
