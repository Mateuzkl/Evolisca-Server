local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 429)

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.90
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.90
	return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")



local crit_combat = createCombatObject()
setCombatParam(crit_combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(crit_combat, COMBAT_PARAM_EFFECT, 429)

local area1 = createCombatArea(AREA_CROSS5X5)
setCombatArea(crit_combat, area1)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 2.10
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 2.10
	return -min, -max
end
setCombatCallback(crit_combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")


local effectCombat = createCombatObject()
local effect_area = createCombatArea(AREA_EMPTYCIRCLE4X4)
setCombatArea(effectCombat, effect_area)
function onEffectTargetTile(cid, pos)
    return doSendMagicEffect(pos, 139)
end
setCombatCallback(effectCombat, CALLBACK_PARAM_TARGETTILE, "onEffectTargetTile")

function onCastSpell(cid, var)
	doSendAuraAnimation(cid, 119, 4)
	doSendAuraAnimation(cid, 119, 3)
	doSendAuraAnimation(cid, 119, 2)
	doSendAuraAnimation(cid, 119, 1)

	if(math.random(1,100) <= 8) then
		doSendAnimatedText(thingPos(cid), "Crit!", COLOR_WHITE)
		doCombat(cid, effectCombat, var)
		return doCombat(cid, crit_combat, var)
	end

	doCombat(cid, effectCombat, var)
	return doCombat(cid, combat, var)
end
