function onSay(cid, words, param, channel)
	if(exhaustion.check(cid, 17011)) then
		doPlayerSendCancel(cid, 'Sorry, you can\'t use talkactions so fast.')
		return doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 17011, 2)
	local state = getCreatureStorage(cid, PlayerStorageKeys.show_precent)	
	if(state <= 0) then
		doSetPlayerShowPercents(cid, true)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ORANGE, "You have enabled showing percents! Now you will see all damages as percents!")
		doCreatureSetStorage(cid, PlayerStorageKeys.show_precent, 1)
	else
		doSetPlayerShowPercents(cid, false)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ORANGE, "You have disabled showing percents! Now you will see normal damage values.")
		doCreatureSetStorage(cid, PlayerStorageKeys.show_precent, 0)
	end	
	return doSendMagicEffect(getCreaturePosition(cid), CONST_ME_MAGIC_GREEN)
end
