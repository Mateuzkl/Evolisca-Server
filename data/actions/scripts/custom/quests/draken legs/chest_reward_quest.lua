function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.grim_quest_check) >= 2 then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Its is emoty ")
				return true
			end

				if getPlayerStorageValue(cid, PlayerStorageKeys.grim_quest_check) == 1 then
					doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a "..getItemNameById(12643)..".")	
					addAttributePoint(cid)
					doPlayerSaveEx(cid)
					setPlayerStorageValue(cid, PlayerStorageKeys.grim_quest_check, 2)
					doPlayerAddItem(cid, 12643, 1)
				else
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to kill the boss first to can get the reward.")
				end
			end
	return true
end
