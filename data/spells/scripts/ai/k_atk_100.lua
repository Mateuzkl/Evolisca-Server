-- haste 
local combatHaste = createCombatObject() 
setCombatParam(combatHaste, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE) 
setCombatParam(combatHaste, COMBAT_PARAM_AGGRESSIVE, 0) 
setCombatParam(combatHaste, COMBAT_PARAM_DISPEL, CONDITION_PARALYZE) 

local condition = createConditionObject(CONDITION_HASTE)
setConditionParam(condition, CONDITION_PARAM_TICKS, 33000)
setConditionParam(condition, CONDITION_PARAM_SPEED, 50)
setCombatCondition(combatHaste, condition)



local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_BLOCKARMOR, false)
setCombatParam(combat, COMBAT_PARAM_BLOCKDEFENCE, true)

function onTargetCreature(cid, target) 
    local position = thingPos(target)
    doSendDistanceShoot({x = position.x + math.random(-5, 5), y = position.y + math.random(-4, 4), z = position.z}, position, CONST_ANI_LARGEROCK)
    doSendMagicEffect(position, CONST_ME_HITAREA)
    return true
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")



local combatAOE = createCombatObject()
setCombatParam(combatAOE, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combatAOE, COMBAT_PARAM_BLOCKARMOR, false)
setCombatParam(combatAOE, COMBAT_PARAM_BLOCKDEFENCE, true)

local area = createCombatArea(AREA_SQUARE1X1)
setCombatArea(combat, area)

function onTargetTile(cid, pos) 
    doSendMagicEffect(pos, 3)
    return doSendDistanceShoot(thingPos(cid), pos, CONST_ANI_LARGEROCK)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETTILE, "onTargetTile")

function onCastSpell(cid, var)
    local target = variantToNumber(var)
    if(isCreature(target)) then 
        if(getCreatureHealth(cid) > 700 and getCreatureCondition(cid, CONDITION_HASTE) == 0) then 
            doCombat(cid, combatHaste, numberToVariant(cid)) 
            doCreatureSay(cid,"utani hur",TALKTYPE_ORANGE_1) 
        end
		if(math.random(1,100) >= 30) then 
            doCombat(cid, combat, numberToVariant(cid)) 
            doCreatureSay(cid,"exorior potens",TALKTYPE_ORANGE_1)	
			doTargetCombatHealth(cid, variantToNumber(var), COMBAT_PHYSICALDAMAGE, -75, -150, CONST_ME_NONE)	
        elseif(math.random(1,2) == 2) then
            doCombat(cid, combatAOE, numberToVariant(cid)) 
            doCreatureSay(cid,"armaor grando",TALKTYPE_ORANGE_1)   
            doTargetCombatHealth(cid, variantToNumber(var), COMBAT_PHYSICALDAMAGE, -250, -330, CONST_ME_NONE)
        else
            doSendAnimatedText(thingPos(cid), "+"..(math.random(120, 220)).."", COLOR_PURPLE)
		end 
    end
	return true
end 
