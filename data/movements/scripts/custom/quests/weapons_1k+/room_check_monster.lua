function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	--18001:18005 - banshees doors|quests
	local pos_to_spectate = nil
	local pos_to_teleport = nil
	if(item.actionid == 10023) then
		pos_to_spectate = {x = 993, y = 692, z = 7}
		pos_to_teleport = {x = 962, y = 711, z = 7}
	elseif(item.actionid == 10024) then
		pos_to_spectate = {x = 956, y = 717, z = 7}
		pos_to_teleport = {x = 961, y = 763, z = 7}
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
