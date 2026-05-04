local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 480)

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local magLevel = getPlayerMagLevel(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.9
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.9
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local effectCombat = createCombatObject()
local effect_area = createCombatArea(AREA_EMPTYCIRCLE4X4)
setCombatArea(effectCombat, effect_area)

function onEffectTargetTile(cid, pos)
    return doSendDistanceShoot(thingPos(cid), pos, 132) and doSendMagicEffect(pos, 479)
end
setCombatCallback(effectCombat, CALLBACK_PARAM_TARGETTILE, "onEffectTargetTile")

function onCastSpell(cid, var)

              doCombat(cid, effectCombat, var)
    return doCombat(cid, combat, var)
end
