local config = {
	cost = 2	-- premium days
}

function onModalWindow(cid, modalWindowId, buttonId, choiceId)
	if modalWindowId ~= 1004 then
        return false
    end
	if buttonId == 2 then
		if getPlayerSex(cid) > 1 then
			return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You cannot change your gender.")
		end

		if getPlayerPremiumDays(cid) < config.cost then
			return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Sorry, you don't have enough premium time. Changing gender costs " .. config.cost .. " premium days.")
		end
			
		if getPlayerPremiumDays(cid) >= config.cost then
			doPlayerAddPremiumDays(cid, -config.cost)
			doPlayerSetSex(cid, getPlayerSex(cid) == PLAYERSEX_FEMALE and PLAYERSEX_MALE or PLAYERSEX_FEMALE)
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have changed your gender.")
			doSendMagicEffect(getCreaturePosition(cid), CONST_ME_MAGIC_RED)
		end
	end
	return true
end
