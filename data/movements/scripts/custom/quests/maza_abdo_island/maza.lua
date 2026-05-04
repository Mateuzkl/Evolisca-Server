function onStepIn(cid, item, position, fromPosition)
	if (isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.maze_abdo_island) <= 0 then
		doCreatureSetStorage(cid, PlayerStorageKeys.maze_abdo_island, 1)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations, you have obtained 2 talent point!")
		addAttributePoint(cid)
		addAttributePoint(cid)
		doGratz(cid)
	end
		doTeleportThing(cid, {x = 952, y = 817, z = 8}, true)
		doSendMagicEffect({x = 952, y = 817, z = 8}, CONST_ME_TELEPORT)
	end
	return true
end