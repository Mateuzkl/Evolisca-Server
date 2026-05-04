function onStepIn(cid, item, position, fromPosition)
local sto_table = getCreatureStorage(cid, PlayerStorageKeys.end_game_weapon_enter_tp)
    if(sto_table >= 1) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 1044, y = 1341, z = 7}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to complete Suzan missions.")
    return false
end
