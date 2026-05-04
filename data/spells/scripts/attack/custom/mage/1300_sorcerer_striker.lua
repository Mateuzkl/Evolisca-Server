local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, 76)


function onGetFormulaValues(cid, level, skill, attack)
	local magLevel = getPlayerMagLevel(cid)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.40
	local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.40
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
setCombatParam(crit_combat, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)

function onGetFormulaValues(cid, level, skill, attack)
	local magLevel = getPlayerMagLevel(cid)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.80
	local max = ((level * 2) + ((magLevel * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.80
	return -min, -max
end

setCombatCallback(crit_combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

function onCritTargetCreature(cid, target)
	if(target and cid and isCreature(target) and isPlayer(cid)) then
		local tar_pos = thingPos(target)
		doSendDistanceShoot(thingPos(cid), tar_pos, 90)
		doSendMagicEffect(tar_pos, CONST_ME_DRAWBLOOD)	
	end
	return true
end
setCombatCallback(crit_combat, CALLBACK_PARAM_TARGETCREATURE, "onCritTargetCreature")

function onCastSpell(cid, var)
    doSendAuraAnimation(cid, 72)
    doSendAuraAnimation(cid, 89, 1)       
	local target = variantToNumber(var)
	if(target and isCreature(target)) then
		if(math.random(1,100) <= 8) then
			doSendAnimatedText(thingPos(cid), "Crit!", COLOR_WHITE)
			return doCombat(cid, crit_combat, var)
		end
	end

	return doCombat(cid, combat, var)
end
