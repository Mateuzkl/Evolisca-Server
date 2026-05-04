function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 1317, y = 825, z = 10}, 9, 9)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if(done) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.hydra_quest_check) <= 0 then
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a yalahari mask.")	
			addAttributePoint(cid)
			doPlayerSaveEx(cid)
			setPlayerStorageValue(cid, PlayerStorageKeys.hydra_quest_check, 1)
			doPlayerAddItem(cid, 9778, 1)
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
