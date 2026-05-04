local function doRestoreStone()
	local switches = {{x = 731, y = 1207, z = 7}, {x = 705, y = 1239, z = 7}, {x = 702, y = 1239, z = 7}, {x = 731, y = 1253, z = 7}, {x = 738, y = 1244, z = 7}}
	for _, pos in ipairs(switches) do
		local switch = getTileItemById(pos, 1946)
		if(switch and switch.uid > 0) then
			doTransformItem(switch.uid, 1945, 1)
		end
	end

	doCreateItem(1304, 1, {x = 740, y = 1251, z = 7})
	return true
end

function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return false
	end

	if(isPlayerGhost(cid)) then
		return true
	end

	local switches = {{x = 731, y = 1207, z = 7}, {x = 705, y = 1239, z = 7}, {x = 702, y = 1239, z = 7}, {x = 731, y = 1253, z = 7}, {x = 738, y = 1244, z = 7}}
	local pass = false

	local count = 0
	for _, pos in ipairs(switches) do
		local switch = getTileItemById(pos, 1946)
		if(switch and switch.uid > 0) then
			count = count + 1
		end
	end

	if(count == #switches) then
		local stone = getTileItemById({x = 740, y = 1251, z = 7}, 1304)
		if(stone and stone.uid > 0) then
			doRemoveItem(stone.uid)
			doSendMagicEffect({x = 740, y = 1251, z = 7}, CONST_ME_POFF)
			addEvent(doRestoreStone, 1000 * 60)
		end
	else
		return doSendMagicEffect(position, CONST_ME_POFF)
	end
	
	return true
end
