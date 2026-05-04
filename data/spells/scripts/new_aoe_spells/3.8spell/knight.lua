local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_DRAWBLOOD)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.80
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.80
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")
local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

local dubble_combat = createCombatObject()
setCombatParam(dubble_combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(dubble_combat, COMBAT_PARAM_EFFECT, CONST_ME_DRAWBLOOD)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 3.6
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 3.6
    return -min, -max
end

setCombatCallback(dubble_combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")
local area1 = createCombatArea(AREA_CROSS5X5)
setCombatArea(dubble_combat, area1)

local effectCombat = createCombatObject()
local effect_area = createCombatArea(AREA_EMPTYCIRCLE4X4)
setCombatArea(effectCombat, effect_area)
function onEffectTargetTile(cid, pos)
    return doSendMagicEffect(pos, 402)
end
setCombatCallback(effectCombat, CALLBACK_PARAM_TARGETTILE, "onEffectTargetTile")


function onCastSpell(cid, var)
	doSendAuraAnimation(cid, 24, 4)
	doSendAuraAnimation(cid, 25, 3)
	doSendAuraAnimation(cid, 24, 2)
	doSendAuraAnimation(cid, 25, 1)
		

    if(math.random(1,100) <= 8) then
		doSendAnimatedText(thingPos(cid), "Dubble!", COLOR_WHITE)
		doCombat(cid, effectCombat, var)
		return doCombat(cid, dubble_combat, var)
	end
	doCombat(cid, effectCombat, var)
	return doCombat(cid, combat, var)
end
