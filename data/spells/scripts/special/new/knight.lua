local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_GREEN)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

local buff = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(buff, CONDITION_PARAM_TICKS, 35 * 1000)
setConditionParam(buff, CONDITION_PARAM_ATTACKSPEED, 170)
setConditionParam(buff, CONDITION_PARAM_MOD_ATTACK, 25)
setConditionParam(buff, CONDITION_PARAM_SUBID, 4)
setConditionParam(buff, CONDITION_PARAM_BUFF, true)
setCombatCondition(combat, buff)

local function tmpEffect(cid, count)
	if(count > 0) then
		doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_RED)
		addEvent(valid(tmpEffect), 250, cid, count - 1)
	end
	return true
end

local function doRageCount(cid, count)
	if (count > 0) then
		local limit = math.floor(getCreatureMaxHealth(cid) / 100 * 40)
		if(getCreatureHealth(cid) > limit) then --lose health
			doTargetCombatHealth(nil, cid, COMBAT_TRUEDAMAGE, -math.floor(limit / 7), -math.floor(limit / 7), CONST_ME_DRAWBLOOD)
		end
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT,  "Rage: "..count)
		addEvent(valid(doRageCount), 1000, cid, count-1)
		tmpEffect(cid, 2)
	end
	return true
end

function onCastSpell(cid, var)
	tmpEffect(cid, 4)
	doCreatureSay(cid, "Rampage!", TALKTYPE_MONSTER)
	doPlayerAddRageCharges(cid, 40)
	doRageCount(cid, 35)
	return doCombat(cid, combat, var)
end
