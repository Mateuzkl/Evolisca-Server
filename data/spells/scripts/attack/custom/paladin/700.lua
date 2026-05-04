local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.80
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.80
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(
    {
        {0, 0, 0, 1, 0, 0, 0},
        {0, 1, 1, 1, 1, 1, 0},
        {0, 1, 1, 1, 1, 1, 0},
        {1, 1, 1, 3, 1, 1, 1},
        {0, 1, 1, 1, 1, 1, 0},
        {0, 1, 1, 1, 1, 1, 0},
        {0, 0, 0, 1, 0, 0, 0}
    }
)
setCombatArea(combat, area)

function onTargetTile(cid, pos) 
        return doSendMagicEffect(pos, 127) and doSendDistanceShoot(thingPos(cid), pos, 30)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETTILE, "onTargetTile")

function onTargetCreature(cid, target)  
    return doSendDistanceShoot(thingPos(cid), thingPos(target), 30) and doSendMagicEffect(thingPos(target), 127)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")
function onTargetCreature(cid, target)  
    return doSendDistanceShoot(thingPos(cid), thingPos(target), 30) and doSendMagicEffect(thingPos(target), CONST_ME_HITAREA)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")





function onCastSpell(cid, var)
    
    return doCombat(cid, combat, var)
end
