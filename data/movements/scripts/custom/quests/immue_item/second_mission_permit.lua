function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return false
	end
	local done_quest = getCreatureStorage(cid, PlayerStorageKeys.immue_npc_missions_check)
	local pos = {x = 1844, y = 741, z = 7}

	if(done_quest ~= 3) then
		return true
	end

	local specs = getSpectators(getThingPosition(cid), 5, 5)
	local teleport = true
	if(specs ~= nil) then
		for _, pid in ipairs(specs) do
			if (isMonster(pid)) then
				teleport = false
				break
			end
		end
	end

		if not (teleport) then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to kill all monsters first! ")
			doTeleportThing(cid, fromPosition, false)
			return true
		end

		if(done_quest >= 1) then
			doTeleportThing(cid, pos, false)
			doCreatureSetStorage(cid, PlayerStorageKeys.immue_npc_missions_check, 4)
			doGratz(cid)
			return true
		end

		return true
	end
