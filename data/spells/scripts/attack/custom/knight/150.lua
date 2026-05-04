local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
setCombatParam(combat, COMBAT_PARAM_USECHARGES, true)

local area = createCombatArea(AREA_SQUARE1X1)
setCombatArea(combat, area)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.42
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.42
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")






local combatupgraded = createCombatObject()
setCombatParam(combatupgraded, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combatupgraded, COMBAT_PARAM_USECHARGES, true)

local area = createCombatArea(AREA_SQUARE2X2)
setCombatArea(combatupgraded, area)

function onTargetTile(cid, position)
    local weapon_type, effect = getItemWeaponType(getPlayerWeapon(cid).uid), CONST_ANI_ARROW
    if weapon_type == WEAPON_SWORD then
        effect = CONST_ANI_WHIRLWINDSWORD
    elseif weapon_type == WEAPON_CLUB then
        effect = CONST_ANI_WHIRLWINDCLUB
    elseif weapon_type == WEAPON_AXE then
        effect = CONST_ANI_WHIRLWINDAXE
    end

    doSendDistanceShoot(getCreaturePosition(cid), position, effect)
    return true
end


function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.55
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.55
	return -min, -max
end

setCombatCallback(combatupgraded, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")
setCombatCallback(combatupgraded, CALLBACK_PARAM_TARGETTILE, "onTargetTile")

function onCastSpell(cid, var)
	if getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_spell_check) >= 1 then
		doCombat(cid, combatupgraded, var)
	else
		doCombat(cid, combat, var)
	end
	return true

end
