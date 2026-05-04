local combat = createCombatObject()
setCombatParam(combat,COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)
setCombatParam(combat,COMBAT_PARAM_EFFECT, 40)

local area = createCombatArea(AREA_BEAM5, AREADIAGONAL_BEAM5)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, maglevel)
	local min = 8000
	local max = 11000
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

function onCastSpell(cid, var)
	return doCombat(cid, combat, var)
end
