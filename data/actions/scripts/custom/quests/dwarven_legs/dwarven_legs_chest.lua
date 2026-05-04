function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x=847, y=819, z=10}, 15, 15)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if(done) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.dwarven_legs_quest_check) <= 0 and getPlayerStorageValue(cid, PlayerStorageKeys.dwarven_legs_boss_check) == 2 then
					doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a "..getItemNameById(2504)..".")	
					addAttributePoint(cid)
					doPlayerSaveEx(cid)
					setPlayerStorageValue(cid, PlayerStorageKeys.dwarven_legs_quest_check, 1)
					doPlayerAddItem(cid, 2504, 1)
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
