function onUse(cid, item, fromPosition, itemEx, toPosition)
	local got_outfit = getCreatureStorage(cid, PlayerStorageKeys.revenant_outfit_unlock)
	if(got_outfit == 1) then
		doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already unlocked this outfit.")
		return true
	end
	
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Revenant outfit.")
		doGratz(cid)
		doSendMagicEffect(fromPosition, CONST_ME_SOUND_YELLOW)
		doRemoveItem(item.uid, 1)
		doCreatureSetStorage(cid, PlayerStorageKeys.revenant_outfit_unlock, 1)
		addAttributePoint(cid)
		doPlayerAddOutfitId(cid, 36, 1)
		doPlayerAddOutfitId(cid, 36, 2)
	return true		
end
