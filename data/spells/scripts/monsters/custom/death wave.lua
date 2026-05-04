local combat = createCombatObject()
setCombatParam(combat,COMBAT_PARAM_TYPE, COMBAT_DEATHDAMAGE)
setCombatParam(combat,COMBAT_PARAM_EFFECT, CONST_ME_MORTAREA)

local area = createCombatArea(AREA_SQUAREWAVE5, AREADIAGONAL_SQUAREWAVE5)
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