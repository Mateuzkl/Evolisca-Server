local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGYBALL)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_SLEEP)

local condition = createConditionObject(CONDITION_MUTED)
setConditionParam(condition, CONDITION_PARAM_TICKS, 3000)
setConditionParam(condition, CONDITION_PARAM_SUBID, 5)

function onCastSpell(cid, var)
	local target = variantToNumber(var)
	if(target and isCreature(target)) then
		doAddCondition(target, condition)
		local value = math.floor(getCreatureMaxMana(cid) * 0.8)
		if(isPlayer(target)) then
			local tar_value = -math.floor(getCreatureMaxMana(target) * 0.8)
			doTargetCombatMana(cid, target, tar_value, tar_value, CONST_ME_LOSEENERGY)
		end
		doSendDistanceShoot(thingPos(target), thingPos(cid), CONST_ANI_ENERGY)
		doSendDistanceShoot(thingPos(target), thingPos(cid), CONST_ANI_ENERGYBALL)
                            
		doCreatureAddMana(cid, value)
	end
	
	return doCombat(cid, combat, var)
end