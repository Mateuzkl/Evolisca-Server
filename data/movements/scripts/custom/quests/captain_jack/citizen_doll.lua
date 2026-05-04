function onStepIn(cid, item, position, fromPosition)
		if(not isPlayer(cid)) then
		return true
	end
	local out_pos = nil
	if (isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.captain_jact_quest) == 1 then
			out_pos = {x = 1064, y = 875, z = 6}
		doPlayerAddItem(cid, 32069, 1)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations, You have found a citizen doll.")
		doTeleportThing(cid, out_pos)
		doSendMagicEffect(out_pos, CONST_ME_TELEPORT)
	else
		doTeleportThing(cid, out_pos)
		doSendMagicEffect(out_pos, CONST_ME_TELEPORT)
	end
	end
	return true
end