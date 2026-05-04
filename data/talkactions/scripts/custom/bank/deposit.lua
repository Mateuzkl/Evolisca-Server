function onSay(cid, words, param, channel)
	if(exhaustion.check(cid, 17011)) then
		doPlayerSendCancel(cid, "You are exhausted.")
		return doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 17011, 2)
	if (param == "") then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the mount of money to deposit.")
		return true
	end
	local worth = tonumber(param)
	if getPlayerMoney(cid) < worth then
		local balance = getPlayerBalance(cid)
        local money = getPlayerMoney(cid)
		doSendPlayerExtendedOpcode(cid, 60, balance)
        doSendPlayerExtendedOpcode(cid, 61, money)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough money.")
	else
		doPlayerDepositMoney(cid, tonumber(param))
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added "..param.." gold coin(s) to your bank balance. Your bank balance is "..getPlayerBalance(cid).." gold coin(s).")
		local balance = getPlayerBalance(cid)
        local money = getPlayerMoney(cid)
		doSendPlayerExtendedOpcode(cid, 60, balance)
        doSendPlayerExtendedOpcode(cid, 61, money)
	end
	return true
end
