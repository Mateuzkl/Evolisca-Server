local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ICEDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, 84)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local magLevel = getPlayerMagLevel(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 2.1
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 2.1
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CROSS5X5)
setCombatArea(combat, area)

function onTargetCreature(cid, target)  
    if(target and isCreature(target)) then
        if(math.random(1,100) <= 6) then           
            doSendMagicEffect(thingPos(target), 113)
             doPlayerAddMana(cid, math.random(3000, 3500))
        end
    end
    return true
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local effectCombat = createCombatObject()
local effect_area = createCombatArea(AREA_EMPTYCIRCLE4X4)
setCombatArea(effectCombat, effect_area)

function onEffectTargetTile(cid, pos)
    return doSendDistanceShoot(thingPos(cid), pos, 115) and doSendMagicEffect(pos, 165)
end
setCombatCallback(effectCombat, CALLBACK_PARAM_TARGETTILE, "onEffectTargetTile")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 115, 2)
    addEvent(valid(doSendAuraAnimation), 150, cid, 115, 1)
    addEvent(valid(doSendAuraAnimation), 200, cid, 115, 2)
    addEvent(valid(doSendAuraAnimation), 250, cid, 115, 1)
    doCombat(cid, effectCombat, var)
    return addEvent(doDelayedTargetCombat, 100, cid, combat, var)
end
