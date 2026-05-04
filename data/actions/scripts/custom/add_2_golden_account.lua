function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isGoldenAccount(cid)) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have Golden Account activated.")
		return true
	end
	doSetGoldenAccount(cid, 48)
	doSendMagicEffect(thingPos(cid), 29)
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You are now a Golden Account player (+2 days).")
	doRemoveItem(item.uid,1)
	return true
end
