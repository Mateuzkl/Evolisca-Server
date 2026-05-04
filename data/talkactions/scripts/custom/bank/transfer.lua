function onSay(cid, words, param)
	if(exhaustion.check(cid, 17011)) then
		doPlayerSendCancel(cid, "You are exhausted.")
		return doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 17011, 2)
	if (param == "") then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the mount of money to transfer.")
		return true
	end
	local t = string.explode(param, ",")
	local m = tonumber(t[2])
	if (not isValidMoney(m)) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the mount of money to transfer.")
		return true
	end
	m = math.abs(m)
	if m <= getPlayerBalance(cid) then
		if playerExists(t[1]) then
			doPlayerTransferMoneyTo(cid, t[1], m)
			local balance = getPlayerBalance(cid)
            local money = getPlayerMoney(cid)
			doSendPlayerExtendedOpcode(cid, 60, balance)
            doSendPlayerExtendedOpcode(cid, 61, money)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have transferred " .. m .. " gold coin(s) to " .. t[1] .. ". Your bank balance is " .. getPlayerBalance(cid) .. " gold coin(s).")
			local target = getPlayerByNameWildcard(t[1])
			if (target) then
				local balance = getPlayerBalance(target)
                local money = getPlayerMoney(target)
				doSendPlayerExtendedOpcode(target, 60, balance)
                doSendPlayerExtendedOpcode(target, 61, money)
				doPlayerSendTextMessage(target, MESSAGE_EVENT_ADVANCE, "You received " .. m .. " gold coin(s) from " .. getCreatureName(cid) .. ". Your bank balance is " .. getPlayerBalance(target) .. " gold coin(s).")
			end
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Player does not exist.")
		end
	else
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough money. Your bank balance is " .. getPlayerBalance(cid) .. " gold coin(s).")
	end
	return true
end
