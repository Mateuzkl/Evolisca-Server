function onStepIn(cid, item, position, fromPosition)
local sto_table = {678765, 678766, 678767, 678768, 678769}
  if(getStorageRange(cid, sto_table)) then
    doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
    local pos = {x = 2244, y = 201, z = 9}
        doTeleportThing(cid, pos)
    return true
  end
  doSendMagicEffect(fromPosition, CONST_ME_POFF)
  doTeleportThing(cid, fromPosition, false)
  doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to interact with every stone in this room.")
  return false
end
