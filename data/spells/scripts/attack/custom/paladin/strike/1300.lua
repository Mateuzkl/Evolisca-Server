local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, 27)
setCombatParam(combat, COMBAT_PARAM_BLOCKDEFENCE, true)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.25
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.25
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

function onTargetCreature(cid, target)
	if(target and cid and isCreature(target) and isPlayer(cid)) then
		local tar_pos = thingPos(target)
         doSendDistanceShoot(thingPos(cid), tar_pos, CONST_ANI_ONYXARROW)
		doSendMagicEffect(tar_pos, CONST_ME_DRAWBLOOD)	
	end
	return true
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local crit_combat = createCombatObject()
setCombatParam(crit_combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(crit_combat, COMBAT_PARAM_BLOCKARMOR, false)
setCombatParam(crit_combat, COMBAT_PARAM_BLOCKDEFENCE, true)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 2) * 0.17) + 1000) * 1.60
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 2) * 0.2) + 1000) * 1.60
	return -min, -max
end

setCombatCallback(crit_combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

function onCritTargetCreature(cid, target)
	if(target and cid and isCreature(target) and isPlayer(cid)) then
		local tar_pos = thingPos(target)
		doSendDistanceShoot(thingPos(cid), tar_pos, 85)
		doSendMagicEffect(tar_pos, CONST_ME_DRAWBLOOD)	
	end
	return true
end
setCombatCallback(crit_combat, CALLBACK_PARAM_TARGETCREATURE, "onCritTargetCreature")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 27)
    doSendAuraAnimation(cid, 44, 1)        
	local target = variantToNumber(var)
	if(target and isCreature(target)) then
		if(math.random(1,100) <= 8) then
			doSendAnimatedText(thingPos(cid), "Crit!", COLOR_WHITE)
			return doCombat(cid, crit_combat, var)
		end
	end

	return doCombat(cid, combat, var)
end
