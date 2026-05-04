local function removeMWallFromPos(position)
	local ids = {1497, 11098, 1499, 11099,45895,45896,45897,45898,45899,45900,45901,45902,45903,45904,45905,45906,45907,45908,45909,45910,45911,45912,45913}
	for _, id in ipairs(ids) do
		local wall = getTileItemById(position, id)
		if(wall and wall.uid > 0) then
			doSendMagicEffect(position, CONST_ME_POFF)
			doRemoveItem(wall.uid)
		end
	end

	return true
end

function onCastSpell(cid, var)
	local positions = {}
	local position = getCreaturePosition(cid)
	table.insert(positions, {x=position.x+1, y=position.y, z=position.z})
	table.insert(positions, {x=position.x-1, y=position.y, z=position.z})
	table.insert(positions, {x=position.x, y=position.y+1, z=position.z})
	table.insert(positions, {x=position.x, y=position.y-1, z=position.z})
	for _, pos in ipairs(positions) do
		removeMWallFromPos(pos)
	end
	return true	
end
