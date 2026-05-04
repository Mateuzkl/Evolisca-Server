local positions = {{x=1139, y=945, z=7}, {x=1143, y=951, z=7}, {x=1133, y=948, z=7}, {x=1148, y=946, z=7}, {x=1150, y=953, z=7}}


function onStepIn(cid, item, position, fromPosition)
    if(not isPlayer(cid)) then
        return true
    end
    if(getStorage(GlobalStorageKeys.bosses_event_on_started) == 1) then
        doSetStorage(GlobalStorageKeys.player_joined_boss_event, getStorage(GlobalStorageKeys.player_joined_boss_event)+1)
        doPlayerSendTextMessage(cid, 21, "Welcome to Bosses event. You need to kill all bosses and enjoy with your reward.")
        if(fromPosition ~= nil) then
            doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        end
        return doTeleportThing(cid, positions[math.random(1,#positions)], false)
    else
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Sorry, event was canceled.")
        doRemoveItem(item.uid, 1)
        return doTeleportThing(cid, getTownTemplePosition(getPlayerTown(cid)), false)
    end

    
    return true
end
