local cond1 = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(cond1, CONDITION_PARAM_TICKS, -1)
setConditionParam(cond1, CONDITION_PARAM_SUBID, 555)

local cond2 = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(cond2, CONDITION_PARAM_TICKS, -1)
setConditionParam(cond2, CONDITION_PARAM_SUBID, 556)

function onLogin(cid)
	if isPlayer(cid) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.max_health) > 0 then
			setConditionParam(cond1, CONDITION_PARAM_STAT_MAXHEALTHPERCENT, 100 + getPlayerStorageValue(cid, PlayerStorageKeys.max_health))
			doAddCondition(cid, cond1)
		else
			doCreatureAddHealth(cid, 1)
		end
		if getPlayerStorageValue(cid, PlayerStorageKeys.max_mana) > 0 then
			setConditionParam(cond2, CONDITION_PARAM_STAT_MAXMANAPERCENT, 100 + getPlayerStorageValue(cid, PlayerStorageKeys.max_mana))
			doAddCondition(cid, cond2)
		else
			doCreatureAddMana(cid, 1)
		end
	end
	return true
end
