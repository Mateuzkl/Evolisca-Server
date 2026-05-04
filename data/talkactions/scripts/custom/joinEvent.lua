local positions = {{x=983, y=1951, z=7}, {x=1002, y=1951, z=7}, {x=1026, y=1948, z=7}, {x=1054, y=1948, z=7}, {x=1071, y=1953, z=7}, {x=1006, y=1940, z=7}, {x=1018, y=1936, z=7}, {x=1052, y=1936, z=7}, {x=1068, y=1941, z=7}, {x=1074, y=1931, z=7}, {x=1059, y=1925, z=7}, {x=1030, y=1926, z=7}, {x=996, y=1930, z=7}, {x=1045, y=1919, z=7}, {x=1060, y=1925, z=7}, {x=1013, y=1915, z=7}, {x=985, y=1916, z=7}, {x=979, y=1935, z=7}, {x=992, y=1913, z=7}, {x=1028, y=1908, z=7}, {x=1014, y=1904, z=7}, {x=980, y=1900, z=7}, {x=999, y=1894, z=7}, {x=980, y=1881, z=7}, {x=985, y=1873, z=7}, {x=1007, y=1924, z=7}, {x=1013, y=1874, z=7}, {x=1015, y=1883, z=7}, {x=1023, y=1875, z=7}, {x=1039, y=1876, z=7}, {x=1038, y=1887, z=7}, {x=1054, y=1878, z=7}, {x=1072, y=1873, z=7}, {x=1075, y=1890, z=7}, {x=1064, y=1886, z=7}, {x=1047, y=1896, z=7}, {x=1050, y=1910, z=7}, {x=1072, y=1909, z=7}}

function onSay(cid, words, param, channel)
	if(exhaustion.check(cid, 92056)) then
		doPlayerSendCancel(cid, 'Sorry, you can\'t use talkactions so fast.')
		return doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 92056, 5)
	local tile = getThingPosition(cid)
	if(not getTilePzInfo(tile) and hasCondition(cid, CONDITION_INFIGHT)) then
		doPlayerSendCancel(cid, "You should wait for battle sign in order to join event.")
		return true
	end

	if(getCreatureStorage(cid, PlayerStorageKeys.player_in_dungeon) > 0) then
		doPlayerSendCancel(cid, "You can't join the event from dungeon.")
		return true
	end

	if getPlayerStorageValue(cid, PlayerStorageKeys.in_daily_reward) >= 1 then
     	doPlayerSendTextMessage(cid,MESSAGE_EVENT_ADVANCE,"You can't join the event from daily reward.")
     	return true
	end

	if(isOnTrainers(cid)) then
		return doPlayerSendCancel(cid, "You need to go out from trainers")
	end

	if(getStorage(13742) <= 0) then
		return doPlayerSendCancel(cid, "No events launched now.")
	end

	if(getCreatureStorage(cid, 92051) > 0) then
		return doPlayerSendCancel(cid, "You have already joined the event.")
	end
	
	local joined = false
	if(getStorage(13743) == 1) then
		local players = doCreateList(92051, 7)
		local players_count = 0
		if(players) then
			players_count = table.getn(players)
		end
		if(players_count >= 8) then --cant join
			return doPlayerSendCancel(cid, "Sorry, but all slots are already taken.")
		else
			doCreatureSetStorage(cid, 92051, 7) -- player inside event
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have joined the Bomberman event. Click on yourself to place bomb. Every placed bomb explodes in few seconds after placing. If you being hit by any bomb or monster, you will be kicked from event. Destroy mushrooms to collect various bonuses. The last player who will stay alive wins the event.")
			joined = true
		end
	elseif(getStorage(GlobalStorageKeys.event_will_start_or_no) == 1) then
	doCreatureSetStorage(cid, PlayerStorageKeys.players_in_event, 1) --player in event
		doPlayerSendTextMessage(cid, 21, "Welcome to the event. You need to survive against Big Foots (Don't even try to fight, just run!). The last man standing - wins.")
		doTeleportThing(cid, positions[math.random(1,#positions)], false)
	else
		return doPlayerSendCancel(cid, "Event was already started.")
	end
	if(joined) then
		local pos = {x=806,y=1337,z=7}
		doTeleportThing(cid, pos)
		doSendMagicEffect(pos, CONST_ME_TELEPORT)
		doPlayerOpenChannel(cid, 7)
		doCleanOutfitCondition(cid)
		doSetPlayerCanLogout(cid, false)
	end
	return true
end
