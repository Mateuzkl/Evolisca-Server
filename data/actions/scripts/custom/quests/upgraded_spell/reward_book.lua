function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 901, y = 788, z = 11}, 8, 8)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if(done) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_spell_check) <= 0 then
					doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You upgraded your spell damage and change effects.")	
					addAttributePoint(cid)
					doGratz(cid)
					setPlayerStorageValue(cid, PlayerStorageKeys.upgraded_spell_check, 1)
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
