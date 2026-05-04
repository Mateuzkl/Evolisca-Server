local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_BLOCKHIT)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_WEAPONTYPE)

local condition = createConditionObject(CONDITION_HASTE)
setConditionParam(condition, CONDITION_PARAM_TICKS, 3000)
setConditionParam(condition, CONDITION_PARAM_SPEED, -250)
setConditionParam(condition, CONDITION_PARAM_SUBID, 2)

local function doDashToTarget(cid, target, toPos)
	local fromPos = thingPos(cid)
	doTeleportThing(cid, toPos, false, true)
	doSendDistanceShoot({x=fromPos.x+1, y=fromPos.y, z=fromPos.z}, toPos, CONST_ANI_ENERGYBALL)
	doSendDistanceShoot({x=fromPos.x-1, y=fromPos.y, z=fromPos.z}, toPos, CONST_ANI_ENERGYBALL)
	doSendDistanceShoot({x=fromPos.x, y=fromPos.y+1, z=fromPos.z}, toPos, CONST_ANI_ENERGYBALL)
	doSendDistanceShoot({x=fromPos.x, y=fromPos.y-1, z=fromPos.z}, toPos, CONST_ANI_ENERGYBALL)
	doStunCreature(target, 1000)
	doAddCondition(target, condition)
	if(isMonster(target)) then
		doPlayerAddSoul(cid, 25)
	end
	
	return true
end

function onCastSpell(cid, var)
	if(getPlayerEventId(cid) > 0 and getPlayerEventId(cid) ~= EVENT_GUILDWAR) then
		return false
	end

	local target = variantToNumber(var)
	if(target and isCreature(target)) then
		local dist = getDistanceBetween(thingPos(cid), thingPos(target))
		if(dist > 3) then
			doPlayerSendCancel(cid, "Target is too far away.")
			return false
		elseif(dist == 1) then
			doPlayerSendCancel(cid, "Target is too close.")
			return false
		end
		local toPos = getClosestFreeTile(cid, thingPos(target), false, true)
		if(canDoCombatLua(cid, target) and toPos and isSightClear(thingPos(cid), toPos, false) and not getTilePzInfo(toPos)) then
			doSetItemOutfit(cid, 1387, 0)
			doDashToTarget(cid, target, toPos)
			return doCombat(cid, combat, var)
		end
	end
	return false
end