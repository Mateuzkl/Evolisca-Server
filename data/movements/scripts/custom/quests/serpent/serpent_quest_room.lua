function onStepIn(cid, item, position, fromPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 1226, y = 879, z = 3}, 9, 9)
		local teleport = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					teleport = false
					break
				end
			end
			if(teleport) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.serpent_quest_check) <= 0 then
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations on completing the quest! Don't forget to collect your reward and enjoy the fruits of your labor!")	
			end
			local pos = {x = 1227, y = 880, z = 2}
				doTeleportThing(cid, pos, false)
			else
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
				doTeleportThing(cid, fromPosition, false)
				return false
			end
		end
	end
	return true
end
