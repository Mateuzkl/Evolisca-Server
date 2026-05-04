function onStepIn(cid, item, position, fromPosition)
    if isPlayer(cid) then
        doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have left your own spawn and there is no way to return without using a spawn parchment.")
        doPlayerSetStorageValue(cid, PlayerStorageKeys.spawn_parchment_super, 0)
    end
    return true
end 