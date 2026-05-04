local function addBack()
	local positions = {{x = 1870, y = 1480, z = 10}, {x = 1869, y = 1481, z = 10}, {x = 1868, y = 1482, z = 10}}
	for _, pos in ipairs(positions) do
		if(not getTileItemById(pos, 1285) or getTileItemById(pos, 1285).uid <= 0) then
			doCreateItem(1285, 1, pos)
			doSendMagicEffect(pos, CONST_ME_POFF)
		end	
	end
	return true
end

local function doCount(cid, count)
	if(isPlayer(cid) and count > 0) then
		local color = COLOR_RED
		if(count >= 8) then
			color = COLOR_GREEN
		elseif(count >= 6) then
			color = COLOR_YELLOW
		elseif(count > 3) then
			color = COLOR_ORANGE
		end
		doSendAnimatedText(thingPos(cid), count, color)
		addEvent(doCount, 1000, cid, count - 1)
	end
	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local positions = {{x = 1870, y = 1480, z = 10}, {x = 1869, y = 1481, z = 10}, {x = 1868, y = 1482, z = 10}}
	local found = false
	for _, pos in ipairs(positions) do
		if(getTileItemById(pos, 1285) and getTileItemById(pos, 1285).uid > 0) then
			doRemoveItem(getTileItemById(pos, 1285).uid, 1)
			doSendMagicEffect(pos, CONST_ME_POFF)
			found = true
		end
	end
	
	if(found) then
		doCount(cid, 18)
		addEvent(addBack, 18 * 1000)
	end
	
	if(item.itemid == 9825) then 
		doTransformItem(item.uid, item.itemid+1)
	elseif(item.itemid == 9826) then
		doTransformItem(item.uid, item.itemid-1)
	end

	return true
end	
