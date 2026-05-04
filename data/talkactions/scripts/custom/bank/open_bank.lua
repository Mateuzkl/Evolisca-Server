function onSay(cid, words, param, channel)
	local balance = getPlayerBalance(cid)
    local money = getPlayerMoney(cid)
	doSendPlayerExtendedOpcode(cid, 60, balance)
    doSendPlayerExtendedOpcode(cid, 61, money)
	return true
end
