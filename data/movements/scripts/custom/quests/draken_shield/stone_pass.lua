function onStepIn(cid, item, position, fromPosition)
		if(not isPlayer(cid)) then
		return false
	end
local done_quest = getCreatureStorage(cid, PlayerStorageKeys.draken_shield_pass_stone)
	if(done_quest >= 1) then
		doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
		return true
	end
	doSendMagicEffect(fromPosition, CONST_ME_POFF)
	doTeleportThing(cid, fromPosition, false)
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Access denied. You do not have permission to proceed.")
	return false
end
