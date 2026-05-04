function onSay(cid, words, param)
	local t = string.explode(param, ",")
	if(not t[1]) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid param specified.")
		return true
	end
	if(t[2]) then
		doSetStorage(t[1], t[2])
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Global Storage [" .. t[1] .. "] = " .. getStorage(t[1]))
	else
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Global Storage [" .. t[1] .. "] = " .. getStorage(t[1]))
	end

	return true
end
