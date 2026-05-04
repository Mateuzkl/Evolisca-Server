local config = {
	-- aspdex
	[10154] = {
		time_storage = PlayerStorageKeys.aspdex_time_storage,
		new_pos = {x = 3290, y = 3996, z = 11},
	},
	-- farfit
	[10155] = {
		time_storage = PlayerStorageKeys.farfit_time_storage,
		new_pos = {x = 3385, y = 3994, z = 11},
	},
	-- qatro
	[10156] = {
		time_storage = PlayerStorageKeys.qatro_time_storage,
		new_pos = {x = 3332, y = 4014, z = 11},
	},
	-- boogey
	[50056] = {
		time_storage = PlayerStorageKeys.boogey_time_storage,
		new_pos = {x = 1210, y = 2801, z = 7},
	},
	-- doomhowl
	[50057] = {
		time_storage = PlayerStorageKeys.doomhowl_time_storage,
		new_pos = {x = 1297, y = 2803, z = 7},
	},
	-- massacre
	[50058] = {
		time_storage = PlayerStorageKeys.massacre_time_storage,
		new_pos = {x = 1210, y = 2863, z = 7},
	},
	-- rotworm queen
	[50059] = {
		time_storage = PlayerStorageKeys.rotworm_queen_time_storage,
		new_pos = {x = 1300, y = 2869, z = 7},
	},
	-- the plasmother
	[50060] = {
		time_storage = PlayerStorageKeys.the_plasmother_time_storage,
		new_pos = {x = 1254, y = 2935, z = 7},
	}
}


function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		local item_uid = config[item.uid]
		if item_uid then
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
	    	end
		end
	end
	return true	
end
