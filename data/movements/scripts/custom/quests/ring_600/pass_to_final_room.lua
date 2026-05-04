function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return false
	end
	local done_quest = getCreatureStorage(cid, PlayerStorageKeys.ring_600_jungle_acce)
	local pos = {x = 1912, y = 1409, z = 14}

	if(done_quest <= 0) then
		doTeleportThing(cid, fromPosition, false)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to use jungle fire first to can enter final room! ")
		return true
	end

	local specs = getSpectators({x = 1910, y = 1372, z = 14}, 8, 8)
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
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
			doTeleportThing(cid, fromPosition, false)
			return true
		end

		if(done_quest >= 1) then
			doTeleportThing(cid, pos, false)
			doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
			return true
		end

		return true
	end
