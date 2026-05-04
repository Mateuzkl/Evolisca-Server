local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local magiclevel = getPlayerMagLevel(cid)
	local min = ((level * 2) + ((magiclevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.75
	local max = ((level * 2) + ((magiclevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.75
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_SQUAREWAVE5, AREADIAGONAL_SQUAREWAVE5)
setCombatArea(combat, area)

function onCastSpell(cid, var)
	return doCombat(cid, combat, var)
end
