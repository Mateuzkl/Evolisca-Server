function onSay(cid, words, param, channel)
	if(param == '') then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Command param required.")
		return true
	end

	local creature = getCreatureByName(param)
	local player = getPlayerByNameWildcard(param)
	local tile = string.explode(param, ",")
	local pos = {x = 0, y = 0, z = 0}
	local uid = tonumber(param)
	
	if(player ~= nil and (not isPlayerGhost(player) or getPlayerGhostAccess(player) <= getPlayerGhostAccess(cid))) then
		pos = getCreaturePosition(player)
	elseif(creature ~= nil and (not isPlayer(creature) or (not isPlayerGhost(creature) or getPlayerGhostAccess(creature) <= getPlayerGhostAccess(cid)))) then
		pos = getCreaturePosition(creature)
	elseif(isInArray({'back', 'last'}, param:lower())) then
		pos = getCreatureLastPosition(cid)
	elseif(tile[2] and tile[3]) then
		if(string.find(tile[1], "{x =")) then --copied pos from mapeditor
			pos = {x = tile[1]:gsub("{x = ", ""), y = tile[2]:gsub("y = ", ""), z = (tile[3]:gsub("z = ", "")):gsub("}","")}
		else
			pos = {x = tile[1], y = tile[2], z = tile[3]}
		end
		
	elseif((uid ~= nil) and uid > 0 and uid < 100000) then
		pos = thingPos(uid)
		if(type(pos) ~= "table") then
			print("this is ok /\\error")
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Seems like target with this uid not exist.")
		else
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, tableToString(pos))
		end
		return true
	else
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid param specified.")
		return true
	end

	if(not pos or isInArray({pos.x, pos.y}, 0)) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Destination not reachable.")
		return true
	end

	pos = getClosestFreeTile(cid, pos, true, false)
	if(not pos or isInArray({pos.x, pos.y}, 0)) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Cannot perform action.")
		return true
	end

	local tmp = getCreaturePosition(cid)
	if(doTeleportThing(cid, pos, true) and not isPlayerGhost(cid)) then
	end

	return true
end

