local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_GREEN)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

local buff = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(buff, CONDITION_PARAM_TICKS, 45 * 1000)
setConditionParam(buff, CONDITION_PARAM_MOD_DEFENSE, -50)
setConditionParam(buff, CONDITION_PARAM_MOD_ATTACK, 130)
setConditionParam(buff, CONDITION_PARAM_SUBID, 3)
setCombatCondition(combat, buff)

local function tmpEffect(cid, count)
	if(count > 0) then
		doSendAuraAnimation(cid, CONST_ANI_ENERGYBALL)
		addEvent(valid(tmpEffect), 250, cid, count - 1)
	end
	return true
end

local function doConcentrationCount(cid, count)
	if(count > 0) then		
		addEvent(valid(doConcentrationCount), 1000, cid, count-1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT,  "Advanced Concentration: "..count)
	end
	
	return true
end

function onCastSpell(cid, var)
	tmpEffect(cid, 8)
	doCreatureSay(cid, "Advanced Concentration!", TALKTYPE_MONSTER)
	doConcentrationCount(cid, 45)
	return doCombat(cid, combat, var)
end
