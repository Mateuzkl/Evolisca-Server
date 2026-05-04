function onStepIn(cid, item, position, fromPosition)
        if(not isPlayer(cid)) then
        return false
    end
local done_quest = getCreatureStorage(cid, PlayerStorageKeys.immue_anhi_pass_check)
    if(done_quest >= 1) then
        doSendMagicEffect({x = 398, y = 1292, z = 7}, CONST_ME_TELEPORT)
        doTeleportThing(cid, {x = 398, y = 1292, z = 7}, true)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Access denied. You do not have permission to proceed. Please complete your interaction with the NPC first.")
    return false
end
