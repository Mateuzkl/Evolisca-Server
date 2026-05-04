local condition = createConditionObject(CONDITION_DRUNK)
setConditionParam(condition, CONDITION_PARAM_TICKS, 1000 * 5)

function onCastSpell(cid, var)
	local centerPos = thingPos(cid)
	local specs = getSpectators(centerPos, 5, 5, false)
	if(specs and #specs >= 1) then
		for _, pid in ipairs(specs) do
			if(isPlayer(pid)) then
				if(math.random(1,100) > 75) then
					doAddCondition(pid, condition)
					doSendMagicEffect(thingPos(pid), 21)
				end
			end
		end
	end
	return true
end
