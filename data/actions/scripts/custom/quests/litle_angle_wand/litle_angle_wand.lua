function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.litle_angle_wand) <= 0 then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a little angel wand.")	
			doPlayerSaveEx(cid)
			setPlayerStorageValue(cid, PlayerStorageKeys.litle_angle_wand, 1)
			doPlayerAddItem(cid, 41090, 1)
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "It is empty.")
		end
	end
	return true
end
