local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 306)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.60
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.60
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

local effectCombat = createCombatObject()
local effect_area = createCombatArea(AREA_EMPTYCIRCLE4X4)
setCombatArea(effectCombat, effect_area)

function onEffectTargetTile(cid, pos)
    return doSendMagicEffect(pos, 299)
end
setCombatCallback(effectCombat, CALLBACK_PARAM_TARGETTILE, "onEffectTargetTile")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 37, 3)
    doSendAuraAnimation(cid, 37, 2)
    doSendAuraAnimation(cid, 37, 4)
    doCombat(cid, effectCombat, var)
    return doCombat(cid, combat, var)
end