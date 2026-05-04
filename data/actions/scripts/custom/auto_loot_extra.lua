function onUse(cid, item, fromPosition, itemEx, toPosition)
	if getPlayerStorageValue(cid, PlayerStorageKeys.auto_loot_extera_slots) <= 0 then
		doCreatureSetStorage(cid, PlayerStorageKeys.auto_loot_extera_slots, 1)
		doSendMagicEffect(fromPosition, CONST_ME_MAGIC_RED)
		doRemoveItem(item.uid, 1)
		doGratz(cid)
	else
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have already used this item once before.")
	end
	return true
end
