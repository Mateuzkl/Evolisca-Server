function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.ring_of_sky_quest) >= 1 then
			doTeleportThing(cid, {x = 2635, y = 1193, z = 7}, false)
		return true
end
		
		local specs = getSpectators({x = 2616, y = 1193, z = 7}, 16, 16)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if(done) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.ring_of_sky_quest) <= 0 then
					doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a "..getItemNameById(2123)..".")	
					addAttributePoint(cid)
					doPlayerSaveEx(cid)
					doTeleportThing(cid, {x = 2635, y = 1193, z = 7}, false)
					setPlayerStorageValue(cid, PlayerStorageKeys.ring_of_sky_quest, 1)
					doPlayerAddItem(cid, 2123, 1)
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
