function onStepIn(cid, item, position, fromPosition)
local sto_table = {679228, 679229}
	if(getStorageRange(cid, sto_table)) then
		doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
		local pos = {x = 1865, y = 1369, z = 11}
				doTeleportThing(cid, pos, false)
		return true
	end
	doSendMagicEffect(fromPosition, CONST_ME_POFF)
	doTeleportThing(cid, fromPosition, false)
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to interact with 2 stone.")
	return false
end
