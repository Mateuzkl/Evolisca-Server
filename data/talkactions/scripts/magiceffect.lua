function onSay(cid, words, param, channel)
	param = tonumber(param)
	if(not param or param < 0 or param > 800) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Numeric param may not be lower than 0 and higher than 500.")
		return true
	end

	doSendMagicEffect(getCreaturePosition(cid), param)
	return true
end
