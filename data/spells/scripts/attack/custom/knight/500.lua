local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_DRAWBLOOD)

function onGetFormulaValues(cid, level, skill, attack)
	local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 0.58
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 0.58
	return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(AREA_CIRCLE2X2)
setCombatArea(combat, area)

function onTargetCreature(cid, target) 
	return doSendDistanceShoot(thingPos(cid), thingPos(target), 24)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

function onCastSpell(cid, var)
	return doCombat(cid, combat, var)
end








