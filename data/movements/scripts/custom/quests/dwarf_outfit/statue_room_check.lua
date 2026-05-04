function onStepIn(cid, item, position, fromPosition)
local sto_table = {678792, 678793, 678794}
    if(getStorageRange(cid, sto_table)) then
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
        local pos = {x = 56, y = 516, z = 12}
                doTeleportThing(cid, pos, false)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to interact with every statue in this room.")
    return false
end
