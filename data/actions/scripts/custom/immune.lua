local allowed_amulets = {40857,2218,2131,2138,7888,23541,2196}
function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(not itemEx) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, not possible.")
		return true
	end
	
	if(not isInArray(allowed_amulets, itemEx.itemid)) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Immunity stones can only be used on permitted amulets.")
		return true
	end
	
	local equip_cancel = false
	for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		if(getPlayerSlotItem(cid, i).uid == itemEx.uid) then
			equip_cancel = true
			break
		end
	end
		
	if(equip_cancel) then
		return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You must DeEquip your amulet before proceeding with the upgrade.")
	end
		
	if(itemEx.type > 1) then
		doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "My apologies, you can only upgrade one item from the stack at a time.")
		return true
	end
	
	local immune = getItemAttribute(itemEx.uid, "immune")
	if (immune ~= nil and (immune >= 1)) then
		doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, this item can not be upgraded anymore.")
		return true
	end

			local immune = getItemAttribute(itemEx.uid, "immune")
		if immune == nil then
		immune = getItemInfo(itemEx.itemid).immune
		end

	local pos = getThingPosition(cid)
	doSendAnimatedText(pos, "Upgraded!", COLOR_GREEN)
	doSendMagicEffect(pos, 30)
	doSendMagicEffect(pos, 66)
	doItemSetAttribute(itemEx.uid, "immune", immune+1)
	doRemoveItem(item.uid, 1)
	------------
	doSendDistanceShoot({x = pos.x + 1, y = pos.y + 1, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	doSendDistanceShoot({x = pos.x - 1, y = pos.y + 1, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	doSendDistanceShoot({x = pos.x + 1, y = pos.y - 1, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	doSendDistanceShoot({x = pos.x - 1, y = pos.y - 1, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	doSendDistanceShoot({x = pos.x + 1, y = pos.y, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	doSendDistanceShoot({x = pos.x - 1, y = pos.y, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	doSendDistanceShoot({x = pos.x, y = pos.y + 1, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	doSendDistanceShoot({x = pos.x , y = pos.y - 1, z = pos.z}, pos, CONST_ANI_THROWINGKNIFE)
	---------------------
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations, you have upgraded your "..getItemNameById(itemEx.itemid).." with immune stone,makes you immune to any damage for 5 seconds  .!")
	return true		
end
