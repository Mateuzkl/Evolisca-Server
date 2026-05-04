local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 39)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.99
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.99
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 119, 3)
    addEvent(valid(doSendAuraAnimation), 150, cid, 119, 2)
    addEvent(valid(doSendAuraAnimation), 200, cid, 119, 1)
    return doCombat(cid, combat, var)
end
