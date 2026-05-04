local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 142)
setCombatParam(combat, COMBAT_PARAM_BLOCKARMOR, true)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local magLevel = getPlayerMagLevel(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.9
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.9
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

function onTargetTile(cid, pos) 
    doSendMagicEffect(pos, 142)
    return doSendDistanceShoot(thingPos(cid), pos, 28)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETTILE, "onTargetTile")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 36, 2, 2000)
              doSendAuraAnimation(cid, 101, 1, 400)
    for i=1,10 do
    local position = getCreaturePosition(cid)
    doSendDistanceShoot({x = position.x + math.random(-7, 7), y = position.y + math.random(-5, 5), z = position.z}, {x = position.x + math.random(-2, 2), y = position.y + math.random(-2, 2), z = position.z}, 101)
    end
    return doCombat(cid, combat, var)
end