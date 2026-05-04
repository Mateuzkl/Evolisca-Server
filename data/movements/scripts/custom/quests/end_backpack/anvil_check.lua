function onStepIn(cid, item, position, fromPosition)
local sto_table = {678812, 678813, 678814, 678815,678816}
	if(getStorageRange(cid, sto_table)) then
		doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
		local pos = {x = 539, y = 986, z = 15}
				doTeleportThing(cid, pos, false)
		return true
	end
	doSendMagicEffect(fromPosition, CONST_ME_POFF)
	doTeleportThing(cid, fromPosition, false)
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "In order to gain entry, you'll need to interact with every stone in this room.")
	return false
end
