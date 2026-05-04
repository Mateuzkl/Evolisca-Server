function onUse(cid, item, fromPosition, itemEx, toPosition)
	local specs = getSpectators({x = 993, y = 692, z = 7}, 7, 6, false)
	local monsters = false
	if(specs ~= nil) then
		for _, pid in ipairs(specs) do
			if(isMonster(pid)) then
				monsters = true
			end
		end
	end
	if(monsters == true) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to clean room first!")
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
		return true
	end
	local stonePos = {x = 984, y = 692, z = 7}
	local stone = getTileItemById(stonePos, 1355) 
	if(stone.uid > 0) then	
		doRemoveItem(stone.uid, 1)
		addEvent(doCreateItem, 60*1000, 1355, 1, stonePos)
		doSendMagicEffect(stonePos, CONST_ME_POFF)
		doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_BLUE)
		doSendMagicEffect(thingPos(item.uid), CONST_ME_BLOCKHIT)
		if(item.itemid == 1945) then    
			doTransformItem(item.uid, item.itemid+1)
		elseif(item.itemid == 1946) then
			doTransformItem(item.uid, item.itemid-1)
		end
	else
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
	end
	return true
end
