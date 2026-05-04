function onSay(cid, words, param, channel)
	local premiumPoints = getPlayerPoints(cid)
	doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
	return true
end
