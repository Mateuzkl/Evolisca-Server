local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

local magic = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(magic, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(magic, CONDITION_PARAM_STAT_MAGICLEVEL, 10)
setConditionParam(magic, CONDITION_PARAM_SUBID, 3)
setConditionParam(magic, CONDITION_PARAM_BUFF, true)
setCombatCondition(combat, magic)


function onCastSpell(cid, var)
		return doCombat(cid, combat, var)
end

