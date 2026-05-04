local config = {
	[35535] = {
		time_storage = 45840,
		new_pos = {x = 692, y = 1062, z = 7},
		out_pos = {x = 684, y = 1057, z = 7},
		bossMinPlayers = 1, -- min players to start the boss fight
        bossMaxPlayers = 4, -- max players to start the boss fight
        playersRoomFromPos = {x = 688, y = 1056, z = 7},  -- players room from pos
        playersRoomToPos = {x = 703, y = 1070, z = 7},    -- players room to pos
	}
}
 local function doCheckRoomForMcing(cid)
	local ret = true
	local _ip = getPlayerIp(cid)
	if(not _ip or _ip == 0) then
		_ip = nil
	end
	local list = doCreateList(479310, 1) --player list who joined
	if(not list) then
		return true
	end
	
	local ips = {} --list of all players ip who joined event
	for _, pid in ipairs(list) do
		local ip = getPlayerIp(pid)
		if(ip ~= 0) then
			table.insert(ips, ip)
		end
	end
	
	local total = 0	
	if(table.getn(ips) > 0) then 
		local tmp = table.find(ips, _ip)
		if(tmp ~= nil) then	
			total = table.countElements(ips, _ip)
		end
	end

	if(total >= 1) then
		ret = false
	end
	return ret
end

function onStepIn(cid, item, position, fromPosition)
	if isPlayer(cid) then
		local item_uid = config[item.uid]
		if item_uid then

            local playersFromPos = item_uid.playersRoomFromPos
            local playersToPos = item_uid.playersRoomToPos

                for _x = playersFromPos.x, playersToPos.x do
                    for _y = playersFromPos.y, playersToPos.y do
                        for _z = playersFromPos.z, playersToPos.z do
                            creatureca = getTopCreature({x = _x, y = _y, z = _z})
                   
                        end
                    end
                end
            local playersRoom = 0
                local player = {}
                for x = playersFromPos.x, playersToPos.x do
                    for y = playersFromPos.y, playersToPos.y do
                        for z = playersFromPos.z, playersToPos.z do
                            local playersPos = {x = x, y = y, z = z, stackpos = 253}
                            local players = getThingfromPos(playersPos)
                            if players.itemid > 0 then
                                if isPlayer(players.uid) == true then
                                    playersRoom = playersRoom + 1
                                    table.insert(player, players.uid)
                                end
                            end
                        end
                    end
                end

	        if doCheckRoomForMcing(cid) == false and getPlayerStorageValue(cid, 479310) < 1 then
	            	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "There is arleady player who have same ip like you.")
	            	doTeleportThing(cid, fromPosition, true)
	            	return true
	            end

                if playersRoom >= item_uid.bossMaxPlayers then
                    doPlayerSendTextMessage(cid,MESSAGE_EVENT_ADVANCE,"Sorry,there full team in boss room.")
                    doTeleportThing(cid, fromPosition, true)
                      return true
                 end

	    	if getPlayerStorageValue(cid, item_uid.time_storage) < os.time() then
				if getPlayerStorageValue(cid, 479310) < 1 then
	    		doTeleportThing(cid, item_uid.new_pos)
	    		doSendMagicEffect(getPlayerPosition(cid), 10)
	    		setPlayerStorageValue(cid, 479310, 1)
	    	else
	    		doTeleportThing(cid, item_uid.out_pos)
	    		setPlayerStorageValue(cid, 479310, 0)
	    		doSendMagicEffect(getPlayerPosition(cid), 10)
	    	end
			else
				local check_storage = getPlayerStorageValue(cid, item_uid.time_storage)
				local check_storage_timer = math.max(check_storage - os.time(), 0)
   				local hours = math.floor(check_storage_timer / (60 * 60))
    			check_storage_timer = check_storage_timer - hours * 60 * 60
    			local minutes = math.floor(check_storage_timer / 60)
				check_storage_timer = check_storage_timer - minutes * 60
				local seconds = check_storage_timer
				local time_msg = string.format("%d hour(s), %d minute(s), %d second(s)", hours, minutes, seconds)
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to wait "..time_msg.." to enter again.")
				doSendMagicEffect(getPlayerPosition(cid), 2)
				doTeleportThing(cid, fromPosition, true)
	    	end
		end
	end
	return true	
end
