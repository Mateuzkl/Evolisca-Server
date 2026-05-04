local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_ICEAREA)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, true)

local area = createCombatArea(AREA_CIRCLE3X3)
setCombatArea(combat, area)

local condition = createConditionObject(CONDITION_HASTE)
setConditionParam(condition, CONDITION_PARAM_TICKS, 5000)
setConditionParam(condition, CONDITION_PARAM_SPEED, -200)
setConditionParam(condition, CONDITION_PARAM_SUBID, 2)

local condition_creature = createConditionObject(CONDITION_HASTE)
setConditionParam(condition_creature, CONDITION_PARAM_TICKS, 5000)
setConditionParam(condition_creature, CONDITION_PARAM_SPEED, -75)
setConditionParam(condition_creature, CONDITION_PARAM_SUBID, 2)

function onTargetCreature(cid, target) 	
	if(isPlayer(cid) and isPlayer(target) and getPlayerParty(cid) ~= nil and getPlayerParty(cid) == getPlayerParty(target)) then
		return true
	end
	
	doSendDistanceShoot(thingPos(cid), thingPos(target), CONST_ANI_SMALLICE)
	doSendMagicEffect(thingPos(target), CONST_ME_STUN)
	if(isPlayer(target)) then
		doStunCreature(target, 1000)
	else  
		doStunCreature(target, 2000)
	end	
	
	doSendMagicEffect(thingPos(target), CONST_ME_MAGIC_RED)
	return (isPlayer(target) and doAddCondition(target, condition) or doAddCondition(target, condition_creature))
end

setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")


function onCastSpell(cid, var)
	return doCombat(cid, combat, var)
end