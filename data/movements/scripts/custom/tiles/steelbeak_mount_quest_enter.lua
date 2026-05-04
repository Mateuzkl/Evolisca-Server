function onStepIn(cid, item, position, fromPosition)
    if isPlayer(cid) then
       if getPlayerStorageValue(cid, PlayerStorageKeys.steelbeak_mount_npc) >= 2 then
        doTeleportThing(cid, {x = 529, y = 914, z = 7}, false)
        doSendMagicEffect(getPlayerPosition(cid), 10)
    else
        doTeleportThing(cid, fromPosition, true)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to done with Ghemour first.")
        doSendMagicEffect(getPlayerPosition(cid), 10)
    end
end
    return true
end 