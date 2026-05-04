local function addBack()
	local positions = {{x=1113, y=883, z=15}, {x=1113, y=884, z=15}, {x=1113, y=885, z=15}}
	for _, pos in ipairs(positions) do
		if(not getTileItemById(pos, 1543) or getTileItemById(pos, 1543).uid <= 0) then
			doCreateItem(1543, 1, pos)
			doSendMagicEffect(pos, CONST_ME_POFF)
		end	
	end
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local positions = {{x=1113, y=883, z=15}, {x=1113, y=884, z=15}, {x=1113, y=885, z=15}}
	local found = false
	for _, pos in ipairs(positions) do
		if(getTileItemById(pos, 1543).uid > 0) then
			doRemoveItem(getTileItemById(pos, 1543).uid, 1)
			doSendMagicEffect(pos, CONST_ME_POFF)
			found = true
		end
	end
	
	-- if(not found) then
		-- for _, pos in ipairs(positions) do
			-- doCreateItem(9486, 1, pos)
			-- doSendMagicEffect(pos, CONST_ME_BLOCKHIT)
		-- end
	-- end
	if(found) then
		doSendAnimatedText({x=1091, y=890, z=15}, "Squek!", COLOR_BLUE)
		doSendAnimatedText({x=1091, y=891, z=15}, "Squek!", COLOR_BLUE)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You're hearing some squeak from the east part of cave.")
		addEvent(addBack, 60 * 1000)
	end
	
	if(item.itemid == 1945) then 
		doTransformItem(item.uid, item.itemid+1)
	elseif(item.itemid == 1946) then
		doTransformItem(item.uid, item.itemid-1)
	end

	return true
end	
