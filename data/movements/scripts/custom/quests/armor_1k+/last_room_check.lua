function onStepIn(cid, item, position, fromPosition)
	if(isPlayer(cid)) then
		local specs = getSpectators({x = 2109, y = 164, z = 5}, 20, 20)
		local teleport = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					teleport = false
					break
				end
			end
			if(teleport) then
			local pos = {x = 2077, y = 166, z = 5}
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
