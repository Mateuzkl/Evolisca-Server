function onUse(cid, item, fromPosition, itemEx, toPosition)
	if getPlayerStorageValue(cid, PlayerStorageKeys.wand_goblin_raid) <= 0 then
		doCreatureSetStorage(cid, PlayerStorageKeys.wand_goblin_raid, 1)
		doPlayerAddItem(cid, 30758, 1)
		doGratz(cid)
	else
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have already taken this weapon.")
	end
	return true
end
