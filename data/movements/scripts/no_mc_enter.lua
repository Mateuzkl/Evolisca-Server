local teleportPosition = {x = 1000, y = 1000, z = 7} -- Change to your teleport position
local storageKey = 12345 -- Unique storage key for tracking

function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

    local playerIp = getPlayerIp(cid)
    local playerAccount = getPlayerAccountId(cid)

    -- Get list of players who have already entered the teleport
    local enteredPlayers = getGlobalStorageValue(storageKey)
    if not enteredPlayers then
        enteredPlayers = {}
    end

    for _, playerInfo in ipairs(enteredPlayers) do
        if playerInfo.ip == playerIp or playerInfo.account == playerAccount then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Someone with the same IP or account has already entered the teleport.")
            doTeleportThing(cid, fromPosition) -- Teleport player back to original position
            doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
            return false
        end
    end

    -- Add player to the list
    table.insert(enteredPlayers, {ip = playerIp, account = playerAccount})
    setGlobalStorageValue(storageKey, enteredPlayers)

    -- Teleport player to the destination
    doTeleportThing(cid, teleportPosition)
    doSendMagicEffect(teleportPosition, CONST_ME_TELEPORT)
    return true
end
