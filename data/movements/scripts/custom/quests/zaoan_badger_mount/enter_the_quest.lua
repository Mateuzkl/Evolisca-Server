local config = {
    itemRequired = 40407, -- Item ID required to initially enter
    teleportTo = {x = 161, y = 607, z = 12}, -- Destination coordinates
    storageKey = PlayerStorageKeys.zaoan_badger_quest_enter, -- Storage key to track entry
    storageValue = 1, -- Value to set when the player meets the requirements
    errorMessage = "You need to possess an Ancient Liche Bone to access the portal!",
    completionMessage = "You have unlocked access to the portal!"
}

function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return false
    end


    if getCreatureStorage(cid, config.storageKey) >= config.storageValue then
        doTeleportThing(cid, config.teleportTo)
    else
        if canPayStar(cid, 600) then
            doPayStar(cid, 600)
            setCreatureStorage(cid, config.storageKey, config.storageValue) -- Grant access
            doTeleportThing(cid, config.teleportTo) -- Teleport the player
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, config.completionMessage) -- Notify the player
        else
            -- Player doesn't meet the requirements
            doTeleportThing(cid, fromPosition) -- Return player to previous position
            doPlayerSendCancel(cid, config.errorMessage) -- Show error message
        end
    end

    return true
end
