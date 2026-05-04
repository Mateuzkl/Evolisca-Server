function onSay(cid, words, param, channel)
	local tokens = getPlayerItemCount(cid,41241)
	doSendPlayerExtendedOpcode(cid, 90, tokens)
	return true
end
