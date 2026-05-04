function onUse(cid, item, fromPosition, itemEx, toPosition)
	local maxs = 200
	if(isPremium(cid)) then
		maxs = 200
	end
	if(getPlayerSoul(cid) == maxs) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have maximum souls.")
		return false
	end
	local souls = maxs - getPlayerSoul(cid)
	doPlayerAddSoul(cid, 50)
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have restored 50 soul points.")
	doSendAnimatedText(thingPos(cid), "+50", COLOR_ORANGE)
	
              doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_BLUE)
	doRemoveItem(item.uid, 1)
	return true
end
