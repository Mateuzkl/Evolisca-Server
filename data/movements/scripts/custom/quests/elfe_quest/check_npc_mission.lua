function onStepIn(cid, item, position, fromPosition)
local sto_table = getCreatureStorage(cid, PlayerStorageKeys.elf_npc_mission)
    if(sto_table >= 2) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 888, y = 337, z = 7}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to complete elf mission.")
    return false
end
