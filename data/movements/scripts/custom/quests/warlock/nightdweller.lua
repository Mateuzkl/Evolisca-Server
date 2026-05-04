function onStepIn(cid, item, position, fromPosition)
local sto_table = {679016, 679017, 679018, 679019}
    if(getStorageRange(cid, sto_table)) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 379, y = 536, z = 12}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to interact with every stone in this room.")
    return false
end
