function onUse(cid, item, fromPosition, itemEx, toPosition)
	local st_table = {678543, 678544, 678545, 678546}
	if(getStorageRange(cid, st_table) and getCreatureStorage(cid, PlayerStorageKeys.fury_quest_check) >= 1) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "It is empty.")
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
		return true
	end

	if(getStorageRange(cid, st_table) and getCreatureStorage(cid, PlayerStorageKeys.fury_quest_check) == -1) then
		doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
		doCreatureSetStorage(cid, PlayerStorageKeys.fury_quest_check, 1)
		doGratz(cid)
		doPlayerAddItem(cid, 2517, 1)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found  "..getItemNameById(2517)..".")
		addAttributePoint(cid)
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have to complete the missions {fire - earth - desert - ice} and come back to get your reward.")
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
		return true
	end
	return true
end
