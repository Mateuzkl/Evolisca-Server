local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_HOLYAREA)

local area = createCombatArea(AREA_CIRCLE3X3)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack)
	 local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.50
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.50
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")


local combatupgraded = createCombatObject()
setCombatParam(combatupgraded, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)
setCombatParam(combatupgraded, COMBAT_PARAM_EFFECT, 95)

local area = createCombatArea(AREA_CIRCLE3X3)
setCombatArea(combatupgraded, area)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.61
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.61
	return -min, -max
end

setCombatCallback(combatupgraded, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

function onCastSpell(cid, var)
	if getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_spell_check) >= 1 then
		doCombat(cid, combatupgraded, var)
	else
		doCombat(cid, combat, var)
	end
	return true

end