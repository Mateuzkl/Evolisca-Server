function onStepIn(cid, item, position, fromPosition)
	if (isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.dragon_lord_quest_check) <= 0 then
		doCreatureSetStorage(cid, PlayerStorageKeys.dragon_lord_quest_check, 1)
		doPlayerAddItem(cid, 7967, 1)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations, You have found a royal ring!")
		addAttributePoint(cid)
		doGratz(cid)
	end
		doTeleportThing(cid, {x = 948, y = 993, z = 10}, true)
		doSendMagicEffect({x = 948, y = 993, z = 10}, CONST_ME_TELEPORT)
	end
	return true
end