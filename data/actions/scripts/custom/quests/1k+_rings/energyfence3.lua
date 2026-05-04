local id, time = 9788, 180
local wall, ratp = {x = 1668, y = 635, z = 13}, {x = 1629, y = 638, z = 12}

local function reset(pos)
	doCreateItem(id, 1, wall)
	doTransformItem(getTileItemById(pos, 9826).uid, 9825)
	local effects = {32,33,34,39}
            doSendDistanceShoot(wall,{x = wall.x + 2,y = wall.y + 2,z = wall.z}, effects[math.random(1,4)])
            doSendDistanceShoot(wall,{x = wall.x + 2,y = wall.y - 2,z = wall.z}, effects[math.random(1,4)])
            doSendDistanceShoot(wall,{x = wall.x - 2,y = wall.y - 2,z = wall.z}, effects[math.random(1,4)])
            doSendDistanceShoot(wall,{x = wall.x - 2,y = wall.y + 2,z = wall.z}, effects[math.random(1,4)])
end


function onUse(cid,item,fromPosition,itemEx,toPosition)
	if item.itemid == 9825 then
		doRemoveItem(getTileItemById(wall, id).uid)
		doCleanTile(ratp, false)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You Removed the crystal, will close in 180 sec.")
		doTargetCombatHealth(0, cid, COMBAT_ENERGYDAMAGE, -300, -500, CONST_ME_ENERGYHIT)
		addEvent(reset, time * 1000, fromPosition)
		doTransformItem(item.uid, 9826)
						for x = 1, 180 do
		local n = 180 - x
			addEvent(doSendAnimatedText, x * 1000, wall, n > 0 and tostring(n), 180)
		end
			local cid_pos = ratp
	--local effects = {28,29,30,35,40,14,10,3,4}
	local pid_pos = wall
	local positions = {{x = cid_pos.x + 1, y = cid_pos.y + 1, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x-1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y-1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y - 1, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y - 1, z = cid_pos.z}}
	local effects = {32,33,34,39}
	for i = 1, #positions do
		doSendDistanceShoot(positions[i], pid_pos, effects[math.random(1,4)])
	end
	
	else
		doPlayerSendDefaultCancel(cid, RETURNVALUE_NOTPOSSIBLE)
	end
	return true
end

