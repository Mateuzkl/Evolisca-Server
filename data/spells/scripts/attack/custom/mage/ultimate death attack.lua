local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGY)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_PURPLEENERGY)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local magLevel = getPlayerMagLevel(cid)
    local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.99
    local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.99
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(
    {
        {0, 0, 1, 1, 1, 0, 0},
        {0, 1, 1, 1, 1, 1, 0},
        {1, 1, 1, 1, 1, 1, 1},
        {1, 1, 1, 2, 1, 1, 1},
        {1, 1, 1, 1, 1, 1, 1},
        {0, 1, 1, 1, 1, 1, 0},
        {0, 0, 1, 1, 1, 0, 0}
    }
)
setCombatArea(combat, area)



function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 35, 1)
              doSendAuraAnimation(cid, 35, 2)
              doSendAuraAnimation(cid, 35, 3)
    
return doCombat(cid, combat, var)
end
