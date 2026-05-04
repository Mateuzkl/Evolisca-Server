local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 156)

function onGetFormulaValues(cid, level, skill, attack)
    local magLevel = getPlayerMagLevel(cid)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.2
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.2
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

local condition = createConditionObject(CONDITION_FREEZING)

setConditionParam(condition, CONDITION_PARAM_DELAYED, 1)
addDamageCondition(condition, 15, 1000, -500)

function onTargetCreature(cid, target)  
    if(target and isCreature(target)) then
            doAddCondition(target, condition)
            doSendMagicEffect(thingPos(target), 78)
    end
    return true
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 86, 3)
    addEvent(valid(doSendAuraAnimation), 150, cid, 86, 3)
    return doCombat(cid, combat, var)
end