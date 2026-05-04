function onUse(cid, item, fromPosition, itemEx, toPosition)
	local storage = 10058
	local which_aid = 19004
	if(item.uid == 10086) then
		storage = 10057
		which_aid = 19005
	end
	if(globalExhaustion.check(storage)) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Nothing here.")
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
		return false
	end
	globalExhaustion.set(storage, 60 * 5)
	local scroll = doCreateItemEx(7491, 1)
	doItemSetAttribute(scroll, "aid", which_aid)
	doPlayerAddItemEx(cid, scroll, true)
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a strange manuscript.")
	return true
end
