function onUse(cid, item, fromPosition, itemEx, toPosition)
	if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end

        local owner_guid = getPlayerGUID(cid)
        local item_owner = getItemAttribute(item.uid, "ownerid")
        if not item_owner or item_owner ~= owner_guid then
            doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "You do not own this item.")
            return true
        end

    if exhaustion.check(cid, PlayerStorageKeys.module_exhausted) then
        return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    end
    exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)
    
	local charges = getPlayerExpPotCharges(cid)
	if(charges >= 1) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, you cant use it now you have to finish your chargs first you have "..charges.." left.")
		return false
	end
	doAddPlayerExpPotCharges(cid, 4000)
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You successfully used the infinity exp. Next 4000 killed monsters will provide you 10% more experience")
	doSendAnimatedText(thingPos(cid), "+4000", COLOR_RED)
	doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_RED)
	--doRemoveItem(item.uid, 1)
	return true
end
