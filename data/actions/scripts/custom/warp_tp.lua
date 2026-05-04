local config = {
	{	-- boss event
		from_pos = {x = 1778, y = 2400, z = 7}, 
		to_pos = {x = 1798, y = 2417, z = 7}
	},	
	{	-- zombie event
		from_pos = {x = 3341, y = 1044, z = 7}, 
		to_pos = {x = 3428, y = 1132, z = 7}
	},
	{	-- bomberman game
		from_pos = {x = 1194, y = 2629, z = 9}, 
		to_pos = {x = 1210, y = 2641, z = 9}
	},
	{	-- dungeon 300
		from_pos = {x = 2713, y = 1505, z = 0},
		to_pos = {x = 2811, y = 1627, z = 15}
	},

	{	-- w8ing room and lsm 
		from_pos = {x = 775, y = 1303, z = 7},
		to_pos = {x = 906, y = 1367, z = 7}
	},

	{	-- bomber
		from_pos = {x = 590, y = 580, z = 7},
		to_pos = {x = 684, y = 649, z = 7}
	},

	{	-- daily bosses
		from_pos = {x = 601, y = 1042, z = 7},
		to_pos = {x = 738, y = 1172, z = 7}
	},

	temple_pos = {x = 1998, y = 2028, z = 7},
	storage = PlayerStorageKeys.warp_items_exhaustion,
	exhaustion_time = 5
}
function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(not isPlayer(cid)) then
		return true
	end

	if exhaustion.check(cid, config.storage) then
    	    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    	    return doPlayerSendCancel(cid, "You are exhausted.")
    	end

    local posCheck = false
    	 for i = 1, #config do
            if isInRange(getPlayerPosition(cid), config[i].from_pos, config[i].to_pos) then
                posCheck = true
            end
        end
        if posCheck == true then
        	return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't use the check point in this place.")
        end

     if getPlayerStorageValue(cid, PlayerStorageKeys.player_in_dungeon) >= 1 then
     	doPlayerSendTextMessage(cid,MESSAGE_EVENT_ADVANCE,"You can't use this while you are in dungeon.")
     		return true
	end

	if getPlayerStorageValue(cid, PlayerStorageKeys.jail_time) >= os.time() then
     	doPlayerSendTextMessage(cid,MESSAGE_EVENT_ADVANCE,"You can't use this while you are in jail.")
     		return true
	end

	if getPlayerStorageValue(cid, PlayerStorageKeys.in_daily_reward) >= 1 then
     	doPlayerSendTextMessage(cid,MESSAGE_EVENT_ADVANCE,"You can't use this while you are in daily reward.")
     		return true
	end

	if (getCreatureCondition(cid,CONDITION_INFIGHT)) or (isPlayerPzLocked(cid)) then
		doPlayerSendTextMessage(cid,MESSAGE_EVENT_ADVANCE,"You can't use this while you are in battle.")
		return true
	end
	
	sendCatacombWindow(cid)
	exhaustion.set(cid, config.storage, config.exhaustion_time)
	return true
end


