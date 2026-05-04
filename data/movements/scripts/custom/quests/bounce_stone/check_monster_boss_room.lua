function onStepIn(cid, item, position, fromPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 1341, y = 947, z = 15}, 14, 14)
		local teleport = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					teleport = false
					break
				end
			end
			if(teleport) then
			local pos = {x = 1336, y = 1004, z = 15}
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
