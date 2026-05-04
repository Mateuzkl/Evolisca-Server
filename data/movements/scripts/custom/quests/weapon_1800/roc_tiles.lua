function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid) or not position or not position.x or position.x == 0) then
		return false
	end
	
	if(isPlayerGhost(cid)) then
		return true
	end

	local storage = 137439
	if(globalExhaustion.check(storage)) then
		return false
	end

	globalExhaustion.set(storage, 120)

	local specs = getSpectators(position, 5, 5, false)
	local count = 0
	local positions = {}
	if(specs) then
		for _, pid in ipairs(specs) do
			if(isPlayer(pid)) then
				count = count + 1
				table.insert(positions, thingPos(pid))
			end
		end
	end

	count = math.min(8, math.max(3, count))

	local monsters = {"elite draken spellweaver", "elite draken spellweaver", "elite draken spellweaver", "elite draken spellweaver", "elite draken spellweaver"}
	local outfits = {10807, 1487, 10808, 8539, 1493}
	for i = 1, count do
		--summon part
		local monster = doCreateMonster(monsters[math.random(1,#monsters)], positions[math.random(1, #positions)], true, false, false, true)
		if(monster) then
			--custom effect and outfit and name?
			doSendMagicEffect(thingPos(monster), CONST_ME_RITUAL)		
			doSetItemOutfit(monster, outfits[math.random(1, #outfits)])
		end
	end	
	
	return true
end
