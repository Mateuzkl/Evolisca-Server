function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end

	if(getCreatureStorage(cid, PlayerStorageKeys.weapons_1k_quests_permission) <= 0) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "You can't pass!")
		if(fromPosition and fromPosition.x > 0) then
			doTeleportThing(cid, fromPosition, true)
		end
		
		return true
	end
	
	doTeleportThing(cid, {x = 993, y = 692, z = 7}, true)
	doSendMagicEffect(thingPos(item.uid), CONST_ME_TELEPORT)
	doSendMagicEffect(thingPos(cid), CONST_ME_TELEPORT)
	return true
end
