local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.50
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.50
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local combat1 = createCombatObject()
setCombatParam(combat1, COMBAT_PARAM_EFFECT, 268)
local area1 = createCombatArea(AREA_EMPTYCIRCLE5X5)
setCombatArea(combat1, area1)

local effectCombat = createCombatObject()
local effect_area = createCombatArea(AREA_EMPTYCIRCLE5X5)
setCombatArea(effectCombat, effect_area)
function onEffectTargetTile(cid, pos)
    return doSendMagicEffect(pos, 478)
end
setCombatCallback(effectCombat, CALLBACK_PARAM_TARGETTILE, "onEffectTargetTile")

function onCastSpell(cid, var)
    addEvent(doSendAuraAnimation, 250, cid, 121, 3)
    addEvent(doSendAuraAnimation, 150, cid, 121, 4)
    doCombat(cid, effectCombat, var)
    doCombat(cid, combat1, var)
    return doCombat(cid, combat, var)
end
