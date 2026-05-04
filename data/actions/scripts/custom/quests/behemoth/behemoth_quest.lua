function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 1724, y = 691, z = 8}, 13, 13)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if(done) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.behemoth_quest_check) <= 0 then
					doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a "..getItemNameById(12642)..".")	
					addAttributePoint(cid)
					doGratz(cid)
					setPlayerStorageValue(cid, PlayerStorageKeys.behemoth_quest_check, 1)
					doPlayerAddItem(cid, 12642, 1)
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
