local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_DRAWBLOOD)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
    local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.15
    local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.15
    return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(
    {
    {0, 0, 1, 1, 1, 1, 1, 0, 0},
    {0, 1, 1, 1, 1, 1, 1, 1, 0},
    {0, 1, 1, 1, 1, 1, 1, 1, 0},
    {1, 1, 1, 1, 3, 1, 1, 1, 1},
    {0, 1, 1, 1, 1, 1, 1, 1, 0},
    {0, 1, 1, 1, 1, 1, 1, 1, 0},
    {0, 0, 1, 1, 1, 1, 1, 0, 0}
}

)
setCombatArea(combat, area)

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, CONST_ANI_FIRE, 2)
    addEvent(valid(doSendAuraAnimation), 150, cid, CONST_ANI_WHIRLWINDAXE, 1)
              addEvent(valid(doSendAuraAnimation), 250, cid, CONST_ANI_WHIRLWINDAXE, 2)
              
               addEvent(valid(doSendAuraAnimation), 250, cid, CONST_ANI_FIRE, 1)
    return doCombat(cid, combat, var)
end










