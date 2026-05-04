local config = {
	temple_pos = {x = 1000, y = 1000, z = 7},
	jail_time_storage = PlayerStorageKeys.jail_time
}
function onStepIn(cid, item, position, fromPosition)
	if isPlayer(cid) then
		if getPlayerStorageValue(cid, config.jail_time_storage) < os.time() then
			doTeleportThing(cid, config.temple_pos, false)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You are free now.")
		else
			doTeleportThing(cid, fromPosition, true)
			doSendMagicEffect(getPlayerPosition(cid), 2)
			local check_storage = getPlayerStorageValue(cid, config.jail_time_storage)
			local check_storage_timer = math.max(check_storage - os.time(), 0)
			local hours = math.floor(check_storage_timer / (60 * 60))
			check_storage_timer = check_storage_timer - hours * 60 * 60
			local minutes = math.floor(check_storage_timer / 60)
			check_storage_timer = check_storage_timer - minutes * 60
			local seconds = check_storage_timer
			local time_msg = string.format("%d hour(s), %d minute(s), %d second(s)", hours, minutes, seconds)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to wait "..time_msg.." to go out from jail.")
		end
	end
	return true
end
