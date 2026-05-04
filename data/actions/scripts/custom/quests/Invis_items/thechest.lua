function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 602, y = 1210, z = 7}, 6, 6)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if(done) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.invis_quest_chest_check) <= 0 then
					doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a "..getItemNameById(21703)..".")	
					addAttributePoint(cid)
					doPlayerSaveEx(cid)
					setPlayerStorageValue(cid, PlayerStorageKeys.invis_quest_chest_check, 1)
					doPlayerAddItem(cid, 21703, 1)
				else
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "It is empty.")
				end
			else
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
				return false
			end
		end
	end
	return true
end
