function onStepIn(cid, item, position, fromPosition)
local sto_table = getCreatureStorage(cid, PlayerStorageKeys.anhi_end_game_charm_npc)
    if(sto_table >= 7) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 590, y = 970, z = 8}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to complete Ramy missions.")
    return false
end
