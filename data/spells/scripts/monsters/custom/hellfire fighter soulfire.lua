local combat = createCombatObject()
setCombatParam(combat,COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
setCombatParam(combat,COMBAT_PARAM_EFFECT, CONST_ME_FIREATTACK)

local condition = createConditionObject(CONDITION_FIRE)
setConditionParam(condition,CONDITION_PARAM_DELAYED, 1)
addDamageCondition(condition, 20, 9000, -10)
setCombatCondition(combat, condition)

local area = createCombatArea(AREA_CROSS6X6)
setCombatArea(combat, area)

function onCastSpell(cid, var)
	return doCombat(cid, combat, var)
end
