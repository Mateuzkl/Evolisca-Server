function onSay(cid, words, param, channel)
	local storage = PlayerStorageKeys.show_distance_effect

	if (param == '') then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Please choose (!distanceeffect on) or (!distanceeffect off) to enable or disable distance effects.")
		return true
	end

	if (param == 'off') and getPlayerStorageValue(cid, storage) == 1 then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your distance effects already disabled.")
	elseif (param == 'off') and getPlayerStorageValue(cid, storage) <= 0 then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your distance effects has been disabled.")
		setPlayerStorageValue(cid, storage, 1)
	elseif (param == 'on') and getPlayerStorageValue(cid, storage) == 1 then
		setPlayerStorageValue(cid, storage, 0)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your distance effects has been enabled.")
	elseif (param == 'on') and getPlayerStorageValue(cid, storage) < 1 then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your distance effects already enabled.")
	end
	return true
end
