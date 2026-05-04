function onStepIn(cid, item, position, fromPosition)
local sto_table = {679103, 679104, 679105, 679106}
    if(getStorageRange(cid, sto_table)) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 17002, y = 16726, z = 11}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to done with all crystal column.")
    return false
end
