local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_ICETORNADO)

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local magiclevel = getPlayerMagLevel(cid)
	local min = ((level * 2) + ((magiclevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.65
	local max = ((level * 2) + ((magiclevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.65
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local combatupgraded = createCombatObject()
setCombatParam(combatupgraded, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)
setCombatParam(combatupgraded, COMBAT_PARAM_EFFECT, 84)

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combatupgraded, area)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local magiclevel = getPlayerMagLevel(cid)
	local min = ((level * 2) + ((magiclevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.75
	local max = ((level * 2) + ((magiclevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.75
	return -min, -max
end

setCombatCallback(combatupgraded, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

function onCastSpell(cid, var)
	if getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_spell_check) >= 1 then
		doCombat(cid, combatupgraded, var)
		doSendAuraAnimation(cid, 109, 4, 400)
	else
		doCombat(cid, combat, var)
	end
	return true

end
