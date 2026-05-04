local function removeTp()
	local tp = getTileItemById({x = 955, y = 1146, z = 11}, 1387)
	if(not tp or tp.uid <= 0) then
		return false
	end	
	doRemoveItem(tp.uid, 1)
	doSendMagicEffect({x = 955, y = 1146, z = 11}, CONST_ME_POFF)
	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local found = false
	if(getTileItemById({x = 955, y = 1146, z = 11}, 1387) and getTileItemById({x = 955, y = 1146, z = 11}, 1387).uid > 0) then		
		found = true
	end
	
	if(not found) then
		doSendAnimatedText({x = 955, y = 1146, z = 11}, "Fhsss!", COLOR_BLUE)
		doSendMagicEffect({x = 955, y = 1146, z = 11}, CONST_ME_TELEPORT)
		doCreateTeleport(1387, {x = 952, y = 1160, z = 9}, {x = 955, y = 1146, z = 11})
		addEvent(removeTp, 120 * 1000)
	end
	
	if(item.itemid == 9825) then 
		doTransformItem(item.uid, item.itemid+1)
	elseif(item.itemid == 8926) then
		doTransformItem(item.uid, item.itemid-1)
	end

	return true
end	
