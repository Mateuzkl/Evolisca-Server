function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.immue_npc_missions_check) > 3 then
			return doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have done from here.")
				end

		local specs = getSpectators(getThingPosition(cid), 5, 5)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if(done) then
				if getPlayerStorageValue(cid, PlayerStorageKeys.immue_npc_missions_check) == 3 then
					doTeleportThing(cid, {x = 1799, y = 867, z = 7})
					doPlayerSaveEx(cid)
				end
			else
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to kill the boss first! ")
				return false
			end
		end
	end
	return true
end
