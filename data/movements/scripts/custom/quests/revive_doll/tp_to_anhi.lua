function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end
local sto_table = getCreatureStorage(cid, PlayerStorageKeys.revive_quest_new_enter)
    if(sto_table >= 2) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 16387, y = 16682, z = 7}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to complete Revive Master missions.")
    return false
end
