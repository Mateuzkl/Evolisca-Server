local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)

local area = createCombatArea(AREA_WAVE6, AREADIAGONAL_WAVE6)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack)
	local min = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.17) + 1000) * 0.28
	local max = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.2) + 1000) * 0.28
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

function onCastSpell(cid, var)
	return doCombat(cid, combat, var)
end
