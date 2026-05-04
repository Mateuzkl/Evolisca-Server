function onUse(cid, item, fromPosition, itemEx, toPosition)
	local charges = getPlayerExpPotCharges(cid)
	local total = charges + 300
	if(total >= 1200) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, you cant use more than 1200 charges.")
		return false
	end
	doAddPlayerExpPotCharges(cid, 300)
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You successfully used the infinity potion. Next "..total.." killed monsters will provide you 10% more experience")
	doSendAnimatedText(thingPos(cid), "+300", COLOR_RED)
	doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_RED)
	doRemoveItem(item.uid, 1)
	return true
end
