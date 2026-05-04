local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 115)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local magLevel = getPlayerMagLevel(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 2.20
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 2.20
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

local crit_combat = createCombatObject()
setCombatParam(crit_combat, COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
setCombatParam(crit_combat, COMBAT_PARAM_EFFECT, 115)

local area1 = createCombatArea(AREA_CROSS5X5)
setCombatArea(crit_combat, area1)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local magLevel = getPlayerMagLevel(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 2.50
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 2.50
    return -min, -max
end
setCombatCallback(crit_combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")


local effectCombat = createCombatObject()
local effect_area = createCombatArea(AREA_EMPTYCIRCLE4X4)
setCombatArea(effectCombat, effect_area)

function onEffectTargetTile(cid, pos)
    return doSendDistanceShoot(thingPos(cid), pos, 114) and doSendMagicEffect(pos, 122)
end
setCombatCallback(effectCombat, CALLBACK_PARAM_TARGETTILE, "onEffectTargetTile")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 114, 2, 2000)
    doSendAuraAnimation(cid, 114, 1, 400)

        if(math.random(1,100) <= 8) then
        doSendAnimatedText(thingPos(cid), "Crit!", COLOR_WHITE)
        doCombat(cid, effectCombat, var)
        return doCombat(cid, crit_combat, var)
    end
    doCombat(cid, effectCombat, var)
    return addEvent(doDelayedTargetCombat, 100, cid, combat, var)
end
