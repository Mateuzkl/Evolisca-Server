local id, time = 5315, 30
local wall, ratp = {x = 1023, y = 979, z = 6}, {x = 1031, y = 975, z = 6}

local function reset(pos)
	doCreateItem(id, 1, wall)
	doTransformItem(getTileItemById(pos, 1946).uid, 1945)
	local effects = {32,33,34,39}
            doSendDistanceShoot(wall,{x = wall.x + 2,y = wall.y + 2,z = wall.z}, effects[math.random(1,4)])
            doSendDistanceShoot(wall,{x = wall.x + 2,y = wall.y - 2,z = wall.z}, effects[math.random(1,4)])
            doSendDistanceShoot(wall,{x = wall.x - 2,y = wall.y - 2,z = wall.z}, effects[math.random(1,4)])
            doSendDistanceShoot(wall,{x = wall.x - 2,y = wall.y + 2,z = wall.z}, effects[math.random(1,4)])
end

local function tmpEffect(wall, count)

	if(count > 0 and getTileItemById(wall, id).uid) == 0 then
		doSendAuraAnimation(wall, CONST_ANI_BULLET)
		doSendAura(wall, 30, 1)
		addEvent(tmpEffect, 250, wall, 30 - 1)
	end
	return true
end

function onUse(cid,item,fromPosition,itemEx,toPosition)
	if item.itemid == 1945 then
		doRemoveItem(getTileItemById(wall, id).uid)
		doCleanTile(ratp, false)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You Removed the wall, will close in 30 sec.")
		doTargetCombatHealth(0, cid, COMBAT_ENERGYDAMAGE, -300, -500, CONST_ME_ENERGYHIT)
		addEvent(reset, time * 1000, fromPosition)
		doTransformItem(item.uid, 1946)
						for x = 1, 30 do
		local n = 30 - x
			addEvent(doSendAnimatedText, x * 1000, wall, n > 0 and tostring(n), 180)
		end
		tmpEffect(wall, 30)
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

