local teleportPosition = {x = 2863, y = 161, z = 6} 
function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end


    local state = getCreatureStorage(cid, PlayerStorageKeys.solarfang_npc)

      if(state < 2) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You need to done with Solarfang first.")
        doTeleportThing(cid, fromPosition)
        doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        return false
    end
    
doTeleportThing(cid, teleportPosition)

return true
end