local config = {
    actionId = 13456,
    teleportTo = {x = 16531, y = 16549, z = 7},
    timeStorage = 679208,
    defaultTime = 600 -- 10 minutes in seconds
}

function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

    local remaining = getPlayerStorageValue(cid, config.timeStorage)
    if remaining < config.defaultTime or remaining == -1 then
        setPlayerStorageValue(cid, config.timeStorage, config.defaultTime)
    else
        setPlayerStorageValue(cid, config.timeStorage, config.defaultTime)
    end

    doTeleportThing(cid, config.teleportTo)
    doSendMagicEffect(config.teleportTo, CONST_ME_TELEPORT)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have 10 minutes inside this area.")

    return true
end
