local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_FIREAREA)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_FIRE)

function onGetFormulaValues(cid, level, skill, attack)
	local min = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.17) + 1000) * 0.7
	local max = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.2) + 1000) * 0.7
	if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
		return -min * 1.1, -max * 1.1
	elseif getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
		return -min * 1.0, -max * 1.0
	elseif getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
		return -min * 0.6, -max * 0.6
	elseif getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
		return -min * 0.4, -max * 0.4		
	end
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local condition = createConditionObject(CONDITION_FIRE)
setConditionParam(condition, CONDITION_PARAM_DELAYED, 1)
addDamageCondition(condition, 15, 1000, -500)
setCombatCondition(combat, condition)

function onCastSpell(cid, var)
		return doCombat(cid, combat, var)
end
