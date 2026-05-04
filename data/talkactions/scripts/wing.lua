function onSay(cid, words, param, channel)
	doPlayerAddWings(cid, 1)
	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "added wings")
	return false
end
