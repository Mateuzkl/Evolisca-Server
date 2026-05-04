function onSay(cid, words, param)
	if isPlayer(cid) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, 'Evolisca current time is: ' .. os.date("%H:%M:%S", os.time()) .. '')
	end
	return true
end
