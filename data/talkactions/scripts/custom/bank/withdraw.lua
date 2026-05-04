function onSay(cid, words, param, channel)
	if(exhaustion.check(cid, 17011)) then
		doPlayerSendCancel(cid, "You are exhausted.")
		return doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 17011, 2)
	if (param == "") then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the mount of money to withdraw.")
		return true
	end
	if (not isValidMoney(tonumber(param))) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the mount of money to withdraw.")
		return true
	end 
	local balance = getPlayerBalance(cid)
    local money = getPlayerMoney(cid)
	if balance < tonumber(param) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough money to withdraw. Your bank balance is "..getPlayerBalance(cid).." gold coin(s).")
		return true
	else
		if (doPlayerWithdrawMoney(cid, tonumber(param))) then
			local balance = getPlayerBalance(cid)
         	local money = getPlayerMoney(cid)
			doSendPlayerExtendedOpcode(cid, 60, balance)
        	doSendPlayerExtendedOpcode(cid, 61, money)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have withdrawn "..param.." gold coin(s). Your bank balance is "..getPlayerBalance(cid).." gold coin(s).")
		end
	end
	return true
end
