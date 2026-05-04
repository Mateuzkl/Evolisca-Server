function onSay(cid, words, param, channel)
	local tokens = getPlayerItemCount(cid,40868)
            doSendPlayerExtendedOpcode(cid,87, tokens)
	return true
end
