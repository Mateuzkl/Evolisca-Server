function onStepIn(cid, item, position, fromPosition)
local sto_table = {679108, 679109, 679102}
    if(getStorageRange(cid, sto_table)) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 17032, y = 16693, z = 3}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to find three chests first.")
    return false
end
