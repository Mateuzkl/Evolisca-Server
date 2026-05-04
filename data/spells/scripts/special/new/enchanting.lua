local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_GREEN_RINGS)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_POISON)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

local buff = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(buff, CONDITION_PARAM_TICKS, 60 * 1000)
setConditionParam(buff, CONDITION_PARAM_ARMORPERCENT, 20)
setConditionParam(buff, CONDITION_PARAM_RESISTPERCENT, 20)
setConditionParam(buff, CONDITION_PARAM_SUBID, 3)
setCombatCondition(combat, buff)

function onCastSpell(cid, var)
	local target = variantToNumber(var)
	if(isPlayer(target)) then
		local cid_pos = thingPos(cid)
		local tar_pos = thingPos(target)

		if(getDistanceBetween(tar_pos, cid_pos) > 5) then
			doPlayerSendCancel(cid, "Target is out of range.")
			return false
		end

		doSendAnimatedText(thingPos(target), "Enchant!", COLOR_YELLOW)
		if(target == cid) then
			doPlayerSendTextMessage(target, MESSAGE_INFO_DESCR, "You're enchanted. Your armor and resistance were increased.")
		else
			doPlayerSendTextMessage(target, MESSAGE_INFO_DESCR, "You're enchanted by "..getCreatureName(cid)..". Your armor and resistance were increased.")
		end
		
		doSendDistanceShoot({x=cid_pos.x-1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLEARTH)
		doSendDistanceShoot({x=cid_pos.x+1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLEARTH)
		doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y-1, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLEARTH)
		doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y+1, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLEARTH)
		doSendMagicEffect(cid_pos, CONST_ME_YELLOW_RINGS)
		return doCombat(cid, combat, var)
	end

	return false
end
