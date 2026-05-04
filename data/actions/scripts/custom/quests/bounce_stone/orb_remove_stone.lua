local positions = {{x=1231, y=969, z=15}}

local function addBack()
	for _, pos in ipairs(positions) do
		local tileItem = getTileItemById(pos, 1304)
		if not tileItem or tileItem.uid <= 0 then
			doCreateItem(1304, 1, pos)
			doSendMagicEffect(pos, CONST_ME_POFF)
		end	
	end
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local found = false
	for _, pos in ipairs(positions) do
		local tileItem = getTileItemById(pos, 1304)
		if tileItem and tileItem.uid > 0 then
			doRemoveItem(tileItem.uid, 1)
			doSendMagicEffect(pos, CONST_ME_POFF)
			found = true
		end
	end
	
	if found then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have removed the stone. You can now pass to the other side.")
		addEvent(addBack, 60 * 1000)
	end

	return true
end
