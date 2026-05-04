local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 39)

function onGetFormulaValues(cid, level, skill, attack)
    local min = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.17) + 1000) * 1.08
    local max = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.2) + 1000) * 1.08
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CIRCLE3X3)
setCombatArea(combat, area)

function onTargetCreature(cid, target)  
    return isCreature(target) and doSendDistanceShoot(thingPos(cid), thingPos(target), 37) and doSendMagicEffect(thingPos(target), 28)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

function onCastSpell(cid, var)
    return doCombat(cid, combat, var)
end
