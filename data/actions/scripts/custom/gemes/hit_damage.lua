local function SendEffects(cid, pid)
	if((not isPlayer(cid)) or (not isPlayer(pid))) then
		return false
	end
	
	local cid_pos = getThingPosition(cid)
	--local effects = {28,29,30,35,40,14,10,3,4}
	local pid_pos = getThingPosition(pid)
	local positions = {{x = cid_pos.x + 1, y = cid_pos.y + 1, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x-1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y-1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y - 1, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y - 1, z = cid_pos.z}}
	local effects = {32,33,34,39}
	for i = 1, #positions do
		doSendDistanceShoot(positions[i], pid_pos, effects[math.random(1,4)])
	end
end

local function Hit(cid, pid, damage)
	if((not isPlayer(cid)) or (not isPlayer(pid))) then
		return false
	end
	if(getDistanceBetween(getThingPosition(cid), getThingPosition(pid)) > 5) then
		return doPlayerSendCancel(cid, "Target is out of range!")
	end
	SendEffects(cid, pid)
	doTargetCombatHealth(cid, pid, COMBAT_PHYSICALDAMAGE, -damage*4, -damage*4, CONST_ME_BLOCKHIT)
end

local function Animation(cid, pid, damage, count)
	if((not isPlayer(cid)) or (not isPlayer(pid))) then
		return false
	end
	
	if(count > 0) then -- animations
		local cid_pos = getThingPosition(cid)
		local VL = {x=cid_pos.x-1, y=cid_pos.y-1, z=cid_pos.z}
		local NL = {x=cid_pos.x-1, y=cid_pos.y+1, z=cid_pos.z}
		local VP = {x=cid_pos.x+1, y=cid_pos.y-1, z=cid_pos.z}
		local NP = {x=cid_pos.x+1, y=cid_pos.y+1, z=cid_pos.z}
		doSendDistanceShoot(VL, VP, CONST_ANI_HOLY)
		addEvent(doSendDistanceShoot, 250, VP, NP, CONST_ANI_HOLY)
		addEvent(doSendDistanceShoot, 500, NP, NL, CONST_ANI_HOLY)
		addEvent(doSendDistanceShoot, 750, NL, VL, CONST_ANI_HOLY)
		addEvent(Animation, 1000, cid, pid, damage, count - 1)
	else
		return Hit(cid, pid, damage)
	end
end

local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_DEATHDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MORTAREA)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_DEATH)

local function remove (cid)
	setPlayerStorageValue(cid, 379081, 0)
	doPlayerRemoveItem(cid, 2156, 1)
return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isDruid(cid)) then
		return doPlayerSendCancel(cid, "Druids are not able to use collector orb!")
	elseif(isSorcerer(cid)) then
		return doPlayerSendCancel(cid, "Sorcerers are not able to use collector orb!")
	end
		if getCreatureStorage(cid, 379081) >= 10 then 
addEvent(remove, 1000, cid)
	end
	local pid = itemEx.uid
	if(not isPlayer(pid)) then
		return doPlayerSendCancel(cid, "You should use that gem on players!")
	end
	local zone = getTileInfo(getThingPosition(cid))
	if ((zone.protection) or (zone.nopvp) or (zone.nologout)) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not use this gem on protection zones, non-pvp zones or no-logout zones.")
		return false
	end
	zone = getTileInfo(getThingPosition(pid))
	if ((zone.protection) or (zone.nopvp) or (zone.nologout)) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not use this gem on protection zones, non-pvp zones or no-logout zones.")
		return false
	end
	if(getCreatureStorage(pid, 17025) == 1) then
		doCreatureSetStorage(cid, 17030, 0)
		doTransformItem(item.uid, 2156)	
		return doPlayerSendCancel(cid, "Player blocked your damage!")
	end
	if (not exhaustion.check(cid, 17031)) then
		doCreatureSetStorage(cid, 17030, 0)
		doTransformItem(item.uid, 2156)
		return doPlayerSendCancel(cid, "You was able to use that gem only in 5 seconds after charging!")
	end
	local damage = (getCreatureStorage(cid, 17030))
	doCreatureSetStorage(cid, 17030, 0)
	Animation(cid, pid, damage, 3)
	doCombat(cid, combat, numberToVariant(pid))
	doTransformItem(item.uid, 2156)
	return true
end
