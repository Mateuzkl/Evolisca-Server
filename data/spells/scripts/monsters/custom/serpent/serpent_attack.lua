function onCastSpell(cid, var)
	local rand = math.random(1,3)
	local position = getCreaturePosition(cid)
	if(rand == 1) then --tp all to me	
		local spectators = getSpectators(position, 7, 7, 0) 	
		if(spectators ~= nil) then
			for _, pid in ipairs(spectators) do
				if(isPlayer(pid) and (math.random(1,2) == 1)) then
					doSendDistanceShoot(thingPos(cid), thingPos(pid), CONST_ANI_EARTH)
					doSendMagicEffect(thingPos(pid), CONST_ME_STUN)
					local timing = {500, 1000, 1500, 2000}
					doStunCreature(pid, timing[math.random(1,4)])
				end
			end
		end
	else --summon
		local counter = 0
		local spectators = getSpectators(position, 7, 7, 0) 
		if(spectators ~= nil) then
			for _, pid in ipairs(spectators) do
				if(isMonster(pid)) then
					counter = counter + 1
				end
			end
		end

		if(counter > 6) then
			return true
		end

		local monsters = {"behemoth","draken elite","grim reaper","hydra", "serpent spawn","necromancer"}
		for i = 1, math.random(1, 5) do
			doCreateMonster(monsters[math.random(1, #monsters)], getClosestFreeTile(cid, position, true, true), true, false, false)
		end		
	end
	return true	
end
