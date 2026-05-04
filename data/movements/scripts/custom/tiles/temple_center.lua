function onStepIn(cid, item, position, fromPosition)
	local pos = getPlayerPosition(cid)
	local effectPositions = {
		{x = pos.x - 1, y = pos.y - 1, z = pos.z},
		{x = pos.x + 1, y = pos.y - 1, z = pos.z},
		{x = pos.x + 1, y = pos.y + 1, z = pos.z},
		{x = pos.x - 1, y = pos.y + 1, z = pos.z}
	}

    if isPlayer(cid) then
        for _, ePos in ipairs(effectPositions) do
        	doSendDistanceShoot(ePos, pos, 3)
        	doSendMagicEffect(ePos, 6)
        	doSendMagicEffect(pos, 5)	
        end
    end
    return true
end
