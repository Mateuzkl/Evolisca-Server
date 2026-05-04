function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if(not isPlayer(cid)) then
		return true
	end

	local lvl_min = nil
	local lvl_max = nil
	
	local event_type = getStorage(13754)
	if(event_type == 1) then -- 500-1000
		lvl_min = 500
		lvl_max = 1000
	elseif(event_type == 2) then -- 1000-1500
		lvl_min = 1000
		lvl_max = 1500
	elseif(event_type == 3) then -- 1500-2500
		lvl_min = 1500
		lvl_max = 2500
	else  -- 2500+
		lvl_min = 2500
		lvl_max = 500000
	end
	
	local lvl = getPlayerLevel(cid)
	if isPlayer(cid) and lvl >= lvl_min and lvl <= lvl_max then
		if(getPlayerAccess(cid) >= LMS_ACCESS_TO_IGNORE_ARENA) then
			addPlayerToLMSArea(cid)
		elseif(#getLMSEventPlayers() < getLMSEventPlayersLimit() and getStorage(LMS_STATUS) == 1) then
			addPlayerToLMSArea(cid)
			doSetPlayerEventId(cid, 3)
			local players_on_arena_count = #getLMSEventPlayers()
			if(players_on_arena_count == getLMSEventPlayersLimit()) then
				doSetStorage(LMS_STATUS, 2)
				doBroadcastMessage("[Last Man Standing Event] Event started.")
				for _, pid in ipairs(getPlayersOnline()) do
					if getPlayerLMSEventStatus(pid) > 0 then
						doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "Event Started, go and fight!")
						doSendMagicEffect(getThingPos(pid), 6)
					end
				end
			else
				doBroadcastMessage("[Last Man Standing Event] "..getCreatureName(cid) .. " has entered. We still need " .. getLMSEventPlayersLimit() - players_on_arena_count .. " players.")
				setPlayerStorageValue(cid, LMS_JOIN, 1)
			end
		else
			doTeleportThing(cid, fromPosition, true)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Event is not yet activated or it's already started, please wait for the event broadcast and try to join again.")
		end
	else
		doTeleportThing(cid, fromPosition, true)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, but only players with levels: "..types_string[getStorage(13754)].." are able to join.")
	end
	return true
end
