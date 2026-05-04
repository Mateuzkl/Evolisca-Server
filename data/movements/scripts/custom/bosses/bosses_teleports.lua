local config = {
	-- lord heskel
	[63500] = {
		time_storage = PlayerStorageKeys.lord_heskel_time_storage,
		cooldown_storage = PlayerStorageKeys.lord_heskel_cooldown_storage,
		new_pos = {x = 257, y = 1193, z = 5}
	},
	-- Omrafir
	[63501] = {
		time_storage = PlayerStorageKeys.omrafir_time_storage,
		cooldown_storage = PlayerStorageKeys.omrafir_cooldown_storage,
		new_pos = {x = 2710, y = 528, z = 7}
	},
	[63502] = {
		time_storage = PlayerStorageKeys.golden_champion_time_storage,
		cooldown_storage = PlayerStorageKeys.golden_champion_cooldown_storage,
		new_pos = {x = 2494, y = 481, z = 11}
	},
	[63503] = {
		time_storage = PlayerStorageKeys.GazHaragoth_time_storage,
		cooldown_storage = PlayerStorageKeys.GazHaragoth_cooldown_storage,
		new_pos = {x = 2397, y = 484, z = 11}
	},
	[63504] = {
		time_storage = PlayerStorageKeys.arachnid_queen_time_storage,
		cooldown_storage = PlayerStorageKeys.arachnid_queen_cooldown_storage,
		new_pos = {x = 2367, y = 383, z = 7}
	}
}


function onStepIn(cid, item, position, fromPosition)
	if isPlayer(cid) then
		local item_uid = config[item.uid]
		if item_uid then
			if getPlayerStorageValue(cid, item_uid.cooldown_storage) < os.time() then
		    	if getPlayerStorageValue(cid, item_uid.time_storage) < os.time() then
		    		doTeleportThing(cid, item_uid.new_pos)
					doSendMagicEffect(getPlayerPosition(cid), 10)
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
		    else
		    	local check_storage = getPlayerStorageValue(cid, item_uid.cooldown_storage)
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
	else
		doTeleportThing(cid, fromPosition, true)
	end
	return true	
end
