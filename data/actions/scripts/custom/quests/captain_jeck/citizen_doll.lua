function onUse(cid, item, fromPosition, itemEx, toPosition)
	if (isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.captain_jact_quest) == 1 then
		doTeleportThing(cid, {x = 1114, y = 852, z = 6}, true)
		doSendMagicEffect({x = 1114, y = 852, z = 6}, CONST_ME_TELEPORT)
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can't go there right now.")
	end	
	end
	return true
end