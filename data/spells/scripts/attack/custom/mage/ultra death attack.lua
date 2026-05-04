local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 131)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local magLevel = getPlayerMagLevel(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.2
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.2
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

local condition = createConditionObject(CONDITION_ENERGY)
setConditionParam(condition, CONDITION_PARAM_DELAYED, 1)
addDamageCondition(condition, 5, 1000, -500)

function onTargetCreature(cid, target)  
    if(target and isCreature(target)) then
            doAddCondition(target, condition)
            doSendMagicEffect(thingPos(target), 47)
    end
    return true
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 45, 1)
    addEvent(valid(doSendAuraAnimation), 250, cid, 45, 2)
              addEvent(valid(doSendAuraAnimation), 450, cid, 45, 3)
    return doCombat(cid, combat, var)
end
