local allowed_amulets = {40857,2218,2131,2138,7888,23541}
function onUse(cid, item, fromPosition, itemEx, toPosition)
if(not itemEx) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, not possible.")
		return true
	end

if(not isInArray(allowed_amulets, itemEx.itemid)) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "This stone is effective on amulets that possess the 'immune' attribute.")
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

	local immune = getItemAttribute(itemEx.uid, "immune")
		if immune == nil then
		immune = getItemInfo(itemEx.itemid).immune
		end

	if (immune ~= nil and (immune >= 1)) then
		doItemSetAttribute(itemEx.uid, "immune", 0)
		doPlayerAddItem(cid, 8300, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have successfully removed an Immunity Stone from this item.")
		doRemoveItem(item.uid, 1)
		doGratz(cid)
		local pos = getThingPosition(cid)
		doSendAnimatedText(pos, "Removed", COLOR_GREEN)
	end
		return true		
end