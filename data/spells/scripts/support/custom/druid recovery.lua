local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_GREEN)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, 0)
setCombatParam(combat, COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_EARTH)

local condition = createConditionObject(CONDITION_REGENERATION)
setConditionParam(condition, CONDITION_PARAM_DELAYED, 1)
setConditionParam(condition, CONDITION_PARAM_TICKS, 1 * 60 * 1000)
setConditionParam(condition, CONDITION_PARAM_MANAGAIN, 500)
setConditionParam(condition, CONDITION_PARAM_MANATICKS, 2000)
setConditionParam(condition, CONDITION_PARAM_BUFF, true)
setConditionParam(condition, CONDITION_PARAM_SUBID, 536)
setCombatCondition(combat, condition)

function onCastSpell(cid, var)
	local pos = getPlayerPosition(cid)
	local effectPositions = {
		{x = pos.x, y = pos.y - 2, z = pos.z},
		{x = pos.x, y = pos.y + 2, z = pos.z},
		{x = pos.x - 2, y = pos.y, z = pos.z},
		{x = pos.x + 2, y = pos.y, z = pos.z},
		{x = pos.x - 1, y = pos.y - 1, z = pos.z},
		{x = pos.x + 1, y = pos.y - 1, z = pos.z},
		{x = pos.x + 1, y = pos.y + 1, z = pos.z},
		{x = pos.x - 1, y = pos.y + 1, z = pos.z}
	}
	for _, ePos in ipairs(effectPositions) do
		doSendDistanceShoot(ePos, pos, CONST_ANI_EARTH)
    end		
	return doCombat(cid, combat, var)
end
