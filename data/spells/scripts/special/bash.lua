local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_BLOCKHIT)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, true)

local area = createCombatArea(AREA_BASH)
setCombatArea(combat, area)

function onTargetCreature(cid, target) 
	doSendMagicEffect(thingPos(target), CONST_ME_STUN)
	return (isPlayer(target) and doStunCreature(target, 1000) or doStunCreature(target, 2000))
end

setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

function onTargetTile(cid, pos)	
    return doSendDistanceShoot(thingPos(cid), pos, 40)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETTILE, "onTargetTile")


function onCastSpell(cid, var)
	return doCombat(cid, combat, var)
end