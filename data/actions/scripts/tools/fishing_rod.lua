local waters = {4614, 4615, 4616, 4617, 4618, 4619, 4620, 4621, 4622, 4623, 4624, 4625, 4665, 4666, 4820, 4821, 4822, 4823, 4824, 4825, 4608, 4609, 4610, 4611, 4612, 4613, 7236}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(not isInArray(waters, itemEx.itemid)) then
		doSendMagicEffect(toPosition, CONST_ME_POFF)
		return false
	end
	if(not exhaustion.check(cid, 15218)) then --first time fishing after a while.
		exhaustion.set(cid, 15218, 1800) -- adding minutes to exhastion, as now we going to count his exaustion	
		doCreatureSetStorage(cid, 15219, 0)
	end
	local get_exh = exhaustion.get(cid, 15218)
	if(get_exh and get_exh > 1800) then
		doPlayerSendCancel(cid, 'Sorry, you is too tired for a fishing now, try again in '..timeString(get_exh - 1800)..'.')
		return true
	end
	local get_clicks = getCreatureStorage(cid, 15219)
	if(not get_clicks or get_clicks <= 0) then
		get_clicks = 1
	end
	get_clicks = get_clicks + 1
	doCreatureSetStorage(cid, 15219, get_clicks)
	if(get_clicks >= 200) then
		doCreatureSetStorage(cid, 15219, 0)
		exhaustion.set(cid, 15218, 3600)
	end
	
	local position = getThingPosition(cid)
	--10:80
	--0.0625:0.5
	--15218:15219 - fishing things
	local formula = getPlayerSkill(cid, SKILL_FISHING) / 160 + 0.5 * math.random()
	--print(formula)
	-- if formula > 0.9 then
		-- doPlayerAddItem(cid, ITEM_MECHANICAL_FISH, 1, true)
	-- else
	-- if(formula > 0.9) then
		-- doPlayerAddItem(cid, ITEM_RAINBOW_TROUT, 1, true)
	-- else
	
	local skip = false
	if(formula > 0.7) then
		doPlayerAddItem(cid, ITEM_GREEN_PERCH, 1, true)
              elseif(formula > 0.6) then
		doPlayerAddItem(cid, 7159, 1, true)
	elseif(formula > 0.55) then
		doPlayerAddItem(cid, ITEM_FISH, 1, true)
	else 
		skip = true
	end
	if(not skip) then
		doPlayerAddSkillTry(cid, SKILL_FISHING, 2)
	end
	doSendMagicEffect(toPosition, CONST_ME_LOSEENERGY)
	
	return true
end
