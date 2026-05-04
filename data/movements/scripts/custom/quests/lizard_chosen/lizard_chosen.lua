function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	--18001:18005 - banshees doors|quests
	local pos_to_spectate = nil
	local storage = nil
	local pos_to_teleport = nil
	if(item.actionid == 15277) then
		pos_to_spectate = {x = 302, y = 558, z = 13}
		pos_to_teleport = {x = 302, y = 546, z = 12}
		storage = PlayerStorageKeys.lizard_first_mission
	elseif(item.actionid == 15278) then
		pos_to_spectate = {x = 234, y = 483, z = 13}
		pos_to_teleport = {x = 234, y = 497, z = 12}
		storage = PlayerStorageKeys.lizard_second_mission
	elseif(item.actionid == 15279) then
		pos_to_spectate = {x = 264, y = 512, z = 13}
		pos_to_teleport = {x = 243, y = 512, z = 13}
		storage = PlayerStorageKeys.lizard_third_mission
	elseif(item.actionid == 15280) then
		pos_to_spectate = {x = 234, y = 655, z = 13}
		pos_to_teleport = {x = 233, y = 640, z = 11}
		storage = PlayerStorageKeys.lizard_four_mission
	elseif(item.actionid == 15281) then
		pos_to_spectate = {x = 204, y = 525, z = 13}
		pos_to_teleport = {x = 207, y = 542, z = 12}
		storage = PlayerStorageKeys.lizard_five_mission
	end

	if(pos_to_spectate == nil or storage == nil or pos_to_teleport == nil) then
		return true
	end
	local specs = getSpectators(pos_to_spectate, 9, 9, false)
	local teleport = true
	if(specs ~= nil) then
		for _, pid in ipairs(specs) do
			if (isMonster(pid)) then
				teleport = false
				break
			end
		end		
	end
	if(teleport) then			
		doTeleportThing(cid, pos_to_teleport)
		doSendMagicEffect(pos_to_teleport, CONST_ME_TELEPORT)
		if(getCreatureStorage(cid, storage) ~= 1) then
			doCreatureSetStorage(cid, storage, 1)
			doGratz(cid)
		end
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
		return false
	end

	return true
end
