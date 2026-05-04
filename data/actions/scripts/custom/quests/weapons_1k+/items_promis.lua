function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(getCreatureStorage(cid, PlayerStorageKeys.weapons_1k_quests_permission) == 1) then
		return true
	end
	
	local ALLOWED_ITEMS = {36449}
	local get_item = getThingFromPos({x = 995, y = 719, z = 7, stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE})
	if(get_item and get_item.uid and get_item.uid > 0) then
		if(isInArray(ALLOWED_ITEMS, get_item.itemid)) then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully sacrificed mighty item, now you can pass. Keep in mind, there are a lot of creatures you going to face inside the teleport.")
			doSendMagicEffect({x = 995, y = 719, z = 7}, CONST_ME_MAGIC_RED)
			doRemoveItem(get_item.uid)
			doCreatureSetStorage(cid, PlayerStorageKeys.weapons_1k_quests_permission, 1)		
			if(item.itemid == 1945) then    
				doTransformItem(item.uid, item.itemid+1)
			elseif(item.itemid == 1946) then
				doTransformItem(item.uid, item.itemid-1)
			end			
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "This item is not a good payment, find tagralt blade!")
			doSendMagicEffect(thingPos(item.uid), CONST_ME_POFF)
		end
	else
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to tagralt blade in order to pass!")
		doSendMagicEffect(thingPos(item.uid), CONST_ME_POFF)
	end

	
	return true
end