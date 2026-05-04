function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isCreature(itemEx.uid) then	
		return doPlayerSendCancel(cid, RETURNVALUE_NOTPOSSIBLE)
	end
--	local ignoredIds={2390, 7958, 8858}

if(isContainer(itemEx.uid)) then
	return doPlayerSendCancel(cid, UpgradeHandler.message.notupgradeable)
	end
	
	--if isInArray(ignoredIds, itemEx.itemid) then
	--	  return doPlayerSendCancel(cid, UpgradeHandler.message.notupgradeable)
    --end

	local equip_cancel = false
	for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		if (getPlayerSlotItem(cid, i).uid == itemEx.uid) then
			equip_cancel = true
			break
		end
	end
	if (equip_cancel) then
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to take off your item before upgrading.")
	end

	local obj = UpgradeHandler:new(itemEx)

	if(obj == false) then
		return doPlayerSendCancel(cid, UpgradeHandler.message.notupgradeable)
	end

	local status = obj:refine(cid, item)
	if status == "success" then
		--doSendAnimatedText(toPosition, "SUCCESS", COLOR_LIGHTGREEN)
        doSendMagicEffect(toPosition, 476)
        doTransformItem(itemEx.uid, 2530, 1) -- copper shield as a temp item
        doTransformItem(itemEx.uid, itemEx.itemid, 1)
	elseif status == "fail" then
		--doSendAnimatedText(toPosition, "FAIL", COLOR_RED)
		doSendMagicEffect(toPosition, 477)
		doTransformItem(itemEx.uid, 2530, 1) -- copper shield as a temp item
        doTransformItem(itemEx.uid, itemEx.itemid, 1)
	else
		doTransformItem(itemEx.uid, 2530, 1) -- copper shield as a temp item
        doTransformItem(itemEx.uid, itemEx.itemid, 1)
		doSendMagicEffect(toPosition, CONST_ME_POFF)
	end
	return true
end
