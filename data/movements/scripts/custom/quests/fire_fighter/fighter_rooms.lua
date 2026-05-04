function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	--18001:18005 - banshees doors|quests
	local pos_to_spectate = nil
	local pos_to_teleport = nil
	if(item.actionid == 15282) then
		pos_to_spectate = {x = 1796, y = 1278, z = 14}
		pos_to_teleport = {x = 1797, y = 1238, z = 14}
	elseif(item.actionid == 15283) then
		pos_to_spectate = {x = 1797, y = 1238, z = 14}
		pos_to_teleport = {x = 1751, y = 1263, z = 14}
	end

	if(pos_to_spectate == nil or pos_to_teleport == nil) then
		return true
	end
	local specs = getSpectators(pos_to_spectate, 14, 14, false)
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
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
		doTeleportThing(cid, fromPosition)
		return true
	end

	return true
end
