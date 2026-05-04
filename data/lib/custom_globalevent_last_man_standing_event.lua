local config = {
	{
		time = 
		{
			"14:00:00", "01:00:00"
		},
		force_start_time = 3,	-- time to force start the event if not enough players entered (minutes)
		force_end_time = 15,	-- time to force end the event if no one won the event (minutes)
		minimum_players = 4	-- minimum players to start the event
	}
}
types_string = {"500 - 1000","1000 - 1500","1500 - 2500","2500+"}
function LastManStandingEventSystem()
	for i = 1, #config do
		local time_to_check = config[i].time
		for z = 1, #time_to_check do
		--if time_to_check[z] == os.date("%X") then
				local function LMSForceEnd()
					if getStorage(LMS_STATUS) == 2 then
						doSetStorage(LMS_STATUS, 0)
						doSetStorage(LMS_PLAYERS_NUMBER, LMS_DEFAULT_NUMBER_OF_PLAYERS)
						doBroadcastMessage("[Last Man Standing Event] Ended after "..config[i].force_end_time.." minutes because there is no winner.")
						for _, pid in ipairs(getPlayersOnline()) do
							if getPlayerLMSEventStatus(pid) > 0 then
								kickPlayerFromLMSArea(pid)
								setPlayerStorageValue(pid, LMS_JOIN, 0)
							end
						end
					end
				end

		local function RemoveTP(count, pos)
	if(count == 0) then
		if(getTileItemById(pos, 1387).uid > 0) then
			doRemoveItem(getTileItemById(pos, 1387).uid, 1)
			doSendMagicEffect(pos, CONST_ME_POFF)
		end
	else
		if(count > 10) then
			doSendAnimatedText(pos, tostring(count), COLOR_LIGHTGREEN)
		else
			doSendAnimatedText(pos, tostring(count), COLOR_DARKRED)
		end
		
		if (count == 10) then
			doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
			doSendMagicEffect(pos, CONST_ME_TUTORIALSQUARE)
		end
		addEvent(RemoveTP, 1000, count-1, pos)
	end
end
				local function LMSForceStart()
					local players_on_arena_count = #getLMSEventPlayers()
					if getStorage(LMS_STATUS) == 2 or getStorage(LMS_STATUS) == 0 then
						addEvent(LMSForceEnd, config[i].force_end_time * 60 * 1000)
					elseif getStorage(LMS_STATUS) == 1 and players_on_arena_count >= config[i].minimum_players then
						doSetStorage(LMS_STATUS, 2)
						doSetStorage(13754, 0)
						doBroadcastMessage("[Last Man Standing Event] Started.")
						for _, pid in ipairs(getPlayersOnline()) do
							if getPlayerLMSEventStatus(pid) > 0 then
								doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "Event Started, go and fight!")
								doSendMagicEffect(getThingPos(pid), 6)
							end
						end
						addEvent(LMSForceEnd, config[i].force_end_time * 60 * 1000)
					else
						doSetStorage(LMS_STATUS, 0)
						doSetStorage(13754, 0)
						doBroadcastMessage("[Last Man Standing Event] Ended because no enough players joined, it needs "..config[i].minimum_players.." players minimum.")
						for _, pid in ipairs(getPlayersOnline()) do
							if getPlayerLMSEventStatus(pid) > 0 then
								kickPlayerFromLMSArea(pid)
								setPlayerStorageValue(pid, LMS_JOIN, 0)
							end			 
						end
					end
				end
				if getStorage(LMS_STATUS) == 0 then
					doSetStorage(LMS_STATUS, 1)
					 local teleport = doCreateItem(1387, 1, {x = 1006, y = 1001, z = 6})
                     doItemSetAttribute(teleport, "aid", 16477)
                     addEvent(RemoveTP, 1000, 179, {x = 1006, y = 1001, z = 6})
                     doSetStorage(13754, math.random(1,4))
					doBroadcastMessage("[Last Man Standing Event] Teleport is opened, " .. getLMSEventPlayersLimit() .. " players to start immediately or "..config[i].minimum_players.." players minimum to start after "..config[i].force_start_time.." minute(s), but only players with levels: "..types_string[getStorage(13754)].." are able to join.")
					addEvent(LMSForceStart, config[i].force_start_time * 60 * 1000)
				end
			end
		end
	--end
	return true
end
