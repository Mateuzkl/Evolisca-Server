local monster_spawns = {{x=983, y=1951, z=7}, {x=1002, y=1951, z=7}, {x=1026, y=1948, z=7}, {x=1054, y=1948, 7}, {x=1071, y=1953, z=7}, {x=1006, y=1940, z=7}, {x=1018, y=1936, z=7}, {x=1052, y=1936, z=7}, {x=1068, y=1941, z=7}, {x=1074, y=1931, z=7}, {x=1059, y=1925, z=7}, {x=1030, y=1926, z=7}, {x=996, y=1930, z=7}, {x=1045, y=1919, z=7}, {x=1060, y=1925, z=7}, {x=1013, y=1915, z=7}, {x=985, y=1916, z=7}, {x=979, y=1935, z=7}, {x=992, y=1913, z=7}, {x=1028, y=1908, z=7}, {x=1014, y=1904, z=7}, {x=980, y=1900, z=7}, {x=999, y=1894, z=7}, {x=980, y=1881, z=7}, {x=985, y=1873, z=7}, {x=1007, y=1924, z=7}, {x=1013, y=1874, z=7}, {x=1015, y=1883, z=7}, {x=1023, y=1875, z=7}, {x=1039, y=1876, z=7}, {x=1038, y=1887, z=7}, {x=1054, y=1878, z=7}, {x=1072, y=1873, z=7}, {x=1075, y=1890, z=7}, {x=1064, y=1886, z=7}, {x=1047, y=1896, z=7}, {x=1050, y=1910, z=7}, {x=1072, y=1909, z=7}}

local monster_spawns_new = {{x=993 ,y=1923 ,z=7}, {x=1020 ,y=1927 ,z=7}, {x=1042 ,y=1929 ,z=7}, {x=991 ,y=1937 ,z=7}, {x=993 ,y=1947 ,z=7}, {x=1021 ,y=1942 ,z=7}, {x=1031 ,y=1935 ,z=7}, {x=1060 ,y=1909 ,z=7}, {x=1060 ,y=1909 ,z=7}, {x=1062 ,y=1899 ,z=7}, {x=998 ,y=1887 ,z=7},{x=998 ,y=1877 ,z=7},{x=1049 ,y=1870 ,z=7},{x=1070 ,y=1922 ,z=7},{x=1036 ,y=1913 ,z=7},{x=990 ,y=1903 ,z=7},{x=1041 ,y=1948 ,z=7},{x=1015 ,y=1894 ,z=7},{x=985 ,y=1878 ,z=7},{x=1006 ,y=1891 ,z=7},{x=1026 ,y=1888 ,z=7},{x=1065 ,y=1879 ,z=7},{x=1047 ,y=1904 ,z=7},{x=1006 ,y=1930 ,z=7},{x=1053 ,y=1930 ,z=7},{x=1066 ,y=1936 ,z=7},{x=1062 ,y=1952 ,z=7},{x=1047 ,y=1953 ,z=7},{x=1032 ,y=1952 ,z=7},{x=1012 ,y=1949 ,z=7},{x=986 ,y=1943 ,z=7},{x=985 ,y=1924 ,z=7},{x=1014 ,y=1915 ,z=7},{x=1020 ,y=1908 ,z=7}}

local monster_spawns_new_new = {{x=979 ,y=1927 ,z=7},{x=1001 ,y=1935 ,z=7},{x=1043 ,y=1936 ,z=7},{x=1037 ,y=1941 ,z=7},{x=1015 ,y=1953 ,z=7},{x=1066 ,y=1949 ,z=7},{x=1064 ,y=1934 ,z=7},{x=1052 ,y=1922 ,z=7},{x=1056 ,y=1886 ,z=7},{x=1064 ,y=1871 ,z=7},{x=1073 ,y=1899 ,z=7},{x=1034,y=1870 ,z=7},{x=1003,y=1870 ,z=7},{x=992 ,y=1871 ,z=7},{x=981 ,y=1887 ,z=7},{x=979 ,y=1908 ,z=7},{x=980 ,y=1929 ,z=7},{x=992 ,y=1953 ,z=7},{x=1030,y=1884 ,z=7},{x=992 ,y=1871 ,z=7}}

local monster_name = "Big Foot"
local test_mode = false


local function CleanBigFoots()
	local monster = getCreatureByName(monster_name)
	if((monster ~= nil) and (isMonster(monster))) then
		doRemoveCreature(monster)
		addEvent(CleanBigFoots,100)
	end
end

local function Spawns(wave) -- spawn monsters
	if(getStorage(GlobalStorageKeys.event_will_start_or_no) == 0) then -- event finished
		CleanBigFoots()
		return true
	end
	
	local players = {}
	local ppls_online = getPlayersOnline()
	for _, pid in ipairs(ppls_online) do
		if getCreatureStorage(pid, PlayerStorageKeys.players_in_event) == 1 then
			table.insert(players, pid)
		end
	end
	local count = #players
	-----
	if wave == 1 then
		doBroadcastMessage("Big Foot Event was started. Totally: "..count.." players joined the event.")
	else
		for _, pid in ipairs(players) do
			doPlayerSendTextMessage(pid, MESSAGE_STATUS_WARNING, "Big Foot Event: Wave number: "..wave..". Totally: "..count.." players are still alive.")
		end
	end
	for i = 1, 2 do
		doCreateMonster(monster_name, monster_spawns[math.random(1,#monster_spawns)], true, false, false)
	end
	
	local rand_player = players[math.random(1,count)]
	if(rand_player and isPlayer(rand_player)) then
		local pos = thingPos(rand_player)
		if(pos.x > 0 and pos.y > 0 and pos.z > 0) then
			local newpos = {x=pos.x+math.random(-6,6), y=pos.y+math.random(-6,6), z=pos.z}
			doCreateMonster(monster_name, newpos, true, false, false)
		end
	end

	if wave > 20 then
		doCreateMonster(monster_name, monster_spawns_new[math.random(1,#monster_spawns_new)], true, false, false)
		local rand_player = players[math.random(1,count)]
		if(rand_player and isPlayer(rand_player)) then
			local pos = thingPos(rand_player)
			if(pos.x > 0 and pos.y > 0 and pos.z > 0) then
				local newpos = {x=pos.x+math.random(-6,6), y=pos.y+math.random(-6,6), z=pos.z}
				doCreateMonster(monster_name, newpos, true, false, false)
			end
		end
	end
	if wave > 40 then
		for i=1, #monster_spawns_new_new do
			doCreateMonster(monster_name, monster_spawns_new_new[i], true, false, false)
		end
	end
	if(wave < 50) then
		local time_to_next = 30 * 1000
		if(test_mode) then
			time_to_next = 1000
		end
		addEvent(Spawns, time_to_next, wave+1)
	else
		print("WARNING! BIG FOOT EVEN WAVE > 50)")
	end
	
end

local function doTeleportsEffects(count)
	local positions = {{x=1001,y=1000,z=6},{x=1001,y=1003,z=6},{x=1005,y=1002,z=6}}
	if(count > 10) then
		for i = 1, 3 do
			doSendMagicEffect(positions[i], CONST_ME_TUTORIALARROW)
			doSendMagicEffect(positions[i], CONST_ME_TUTORIALSQUARE)
		end
		addEvent(doTeleportsEffects, 1000 * 9, count - 9)
	end
end

local function doHostTeleports(count)
	local positions = {{x=1001,y=1000,z=6},{x=1001,y=1003,z=6},{x=1005,y=1002,z=6}}
	if(count == 300) then -- just launched, make teleports.
		for i = 1, 3 do
			local item = doCreateItem(1397, 1, positions[i])
			doItemSetAttribute(item, "aid", 16476)
			doSendAnimatedText(positions[i], "Join!", math.random(1,245))
		end
		doTeleportsEffects(300)
		addEvent(doHostTeleports, 1000 * 2, count - 2)
	elseif(count > 5) then
		for i = 1, 3 do
			doSendAnimatedText(positions[i], "Join!", math.random(1,245))
		end
		addEvent(doHostTeleports, 1000 * 2, count - 2)
	elseif(count <= 5) then -- remove teleports
		for i = 1, 3 do
			if(getTileItemById(positions[i], 1397).uid > 0) then
				doRemoveItem(getTileItemById(positions[i], 1397).uid, 1)
				doSendMagicEffect(positions[i], CONST_ME_POFF)
			end
		end	
	end
end

local function EventStart()
	local players = {}
	local ppls_online = getPlayersOnline()
	for _, pid in ipairs(ppls_online) do
		if getCreatureStorage(pid, PlayerStorageKeys.players_in_event) == 1 then
			table.insert(players, pid)
			doSetFixedSpeed(pid, 600)
			--registerCreatureEvent(pid, "Big_Foot")
		end
	end
	local min_players = 4
	if(test_mode) then
		min_players = 2
	end
	if(not players[1] or #players <= min_players) then -- cancel event
		doSetStorage(GlobalStorageKeys.event_will_start_or_no, 0) -- event not started
		for _, pid in ipairs(ppls_online) do
			if getCreatureStorage(pid, PlayerStorageKeys.players_in_event) == 1 then
				doCreatureSetStorage(pid, PlayerStorageKeys.players_in_event, 0)
				doTeleportToTemple(pid)
			end
		end
		return doBroadcastMessage("Big Foot Event was canceled. Reason: only "..#players.." joined the event.")
	end
	doSetStorage(GlobalStorageKeys.event_will_start_or_no, 2) -- event in progress
	doSetStorage(GlobalStorageKeys.how_many_players_in_event, tonumber(#players))
	Spawns(1)
end

local function PrepareEvent(minutes)
	if minutes == 1 then -- start
		addEvent(EventStart,1000*60)	
	else --rotating
		doBroadcastMessage("If you want to join the Big Foot Event, catch the teleport on the second floor of the temple. The event will launch in "..minutes.." minute"..(minutes == 1 and "" or "s")..".")
		addEvent(PrepareEvent,1000*60, minutes-1)
	end
end

function onTime(interval, lastExecution)
	if(getStorage(GlobalStorageKeys.event_will_start_or_no) ~= 0) then -- event runing
		print("BIG FOOT CANCEL!")
		return false
	end
	doSetStorage(GlobalStorageKeys.event_will_start_or_no, 1)--starting event
	
	local when = 5
	if(test_mode) then
		when = 1
	end
	doBroadcastMessage("Big Foot Event has been started, if you want to join, catch the teleport on the second floor of the temple. Event will be launched in "..(when).." minute"..(when == 1 and "" or "s")..".")
	PrepareEvent(when)
	doHostTeleports(300)
	return true
end
