local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_GIFT_WRAPS)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

local condition = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(condition, CONDITION_PARAM_TICKS, 20000)
setConditionParam(condition, CONDITION_PARAM_SKILL_DISTANCEPERCENT, 165)
setConditionParam(condition, CONDITION_PARAM_BUFF, true)
setCombatCondition(combat, condition)

local speed = createConditionObject(CONDITION_PARALYZE)
setConditionParam(speed, CONDITION_PARAM_TICKS, 20000)
setConditionParam(speed, CONDITION_PARAM_SPEED, -500)
setCombatCondition(combat, speed)




local function tmpEffect(cid, count)
	if(count > 0) then
		doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_RED)
		addEvent(valid(tmpEffect), 250, cid, count - 1)
	end
	return true
end
		
local function doSharpnessCount(cid, count)
	if (count > 0) then
                            doSendAuraAnimation(cid, 40, 1)
	addEvent(valid(doSendAuraAnimation), 150, cid, 40, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT,  "Sharpness: "..count)
		addEvent(valid(doSharpnessCount), 1000, cid, count-1)
	end
	return true
end

function onCastSpell(cid, var)
	tmpEffect(cid, 8, 300)
	doCreatureSay(cid, "Sharp!", TALKTYPE_MONSTER)
	doSharpnessCount(cid, 20)
	return doCombat(cid, combat, var)
end

