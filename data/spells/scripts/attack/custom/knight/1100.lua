local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_DRAWBLOOD)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.90
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.90
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CIRCLE3X3)
setCombatArea(combat, area)

function onTargetCreature(cid, target)  
    return doSendDistanceShoot(thingPos(cid), thingPos(target), CONST_ANI_WHIRLWINDSWORD) and doSendMagicEffect(thingPos(target), CONST_ME_BLOODSTRIKE)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local condition = createConditionObject(CONDITION_BLEEDING)
setConditionParam(condition, CONDITION_PARAM_DELAYED, 1)
addDamageCondition(condition, 5, 1000, -300)

function onTargetCreature(cid, target)  
    return doAddCondition(target, condition)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

function onCastSpell(cid, var)
              doSendMagicEffect(thingPos(cid), CONST_ME_BEAM)
              doSendAuraAnimation(cid, 24, 4)
              addEvent(valid(doSendAuraAnimation), 200, cid, 24, 2)
    addEvent(valid(doSendAuraAnimation), 350, cid, 40, 4)
    return doCombat(cid, combat, var) 
end










