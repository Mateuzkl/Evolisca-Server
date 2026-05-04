function onStepIn(cid, item, position, fromPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 2246, y = 465, z = 11}, 25, 25, false)
		local teleport = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					teleport = false
					break
				end
			end
			if(teleport) then
				local pos = {x = 2250, y = 454, z = 6}
				setPlayerStorageValue(cid, PlayerStorageKeys.legendary_warrior_unlock, 1)
				doTeleportThing(cid, pos, true)
				doSendMagicEffect(pos, CONST_ME_TELEPORT)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations, you obtain legendary warrior outfit!")	
			else
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
				return false
			end
		end
	end
	return true
end
