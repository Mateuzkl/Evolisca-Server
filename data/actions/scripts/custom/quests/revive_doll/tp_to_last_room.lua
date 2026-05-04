local config = {
    requiredPlayerItem = {id = 45752, count = 4},
    teleportTo = {x = 16536, y = 16490, z = 7},
    storageTime = 679207,
    storageReset = 679208,
    done = 679218,
    timeToAdd = 180, -- 3 minutes
    teleportDelay = 1000 -- milliseconds (1 second)
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local done_quest = getPlayerStorageValue(cid, config.done)
    if done_quest >= 1 then
        doTeleportThing(cid, config.teleportTo)
        doSendMagicEffect(config.teleportTo, CONST_ME_TELEPORT)
        return true
    end

     if getStorage(17576) >= os.time() then
    if getPlayerItemCount(cid, config.requiredPlayerItem.id) < config.requiredPlayerItem.count then
        return doPlayerSendCancel(cid, "You need at least 4 of item ID " .. config.requiredPlayerItem.id .. ".")
    end

    doPlayerRemoveItem(cid, config.requiredPlayerItem.id, config.requiredPlayerItem.count)
    setPlayerStorageValue(cid, config.storageReset, 0)
    setPlayerStorageValue(cid, config.done, 1)

    local current = getPlayerStorageValue(cid, config.storageTime)
    if current < os.time() then current = os.time() end
    setPlayerStorageValue(cid, config.storageTime, current + config.timeToAdd)

    addEvent(function()
        if isPlayer(cid) then
            doTeleportThing(cid, config.teleportTo)
            doSendMagicEffect(config.teleportTo, CONST_ME_TELEPORT)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been teleported here. You have 3 minutes to search and touch something in this area, then go to the lever with your team. If time runs out, you will die.")
        end
    end, config.teleportDelay)

else
            doPlayerSendCancel(cid, "The required item is not placed on the tile.")
        doSendMagicEffect(fromPosition, CONST_ME_POFF)
    end
    return true
end
