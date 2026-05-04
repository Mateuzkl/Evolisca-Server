function onCastSpell(cid, var)
	local rand = math.random(1,3)
	local position = getCreaturePosition(cid)
	if(rand == 1) then --tp all to me	
		local spectators = getSpectators(position, 7, 7, 0) 
		if(spectators ~= nil) then
			for _, pid in ipairs(spectators) do
				if(isPlayer(pid) and (math.random(1,2) == 1)) then
					local where = getClosestFreeTile(cid, position, true, true)
					doSendDistanceShoot(thingPos(pid), where, CONST_ANI_ENERGY)
					doTeleportThing(pid, where)
					doSendDistanceShoot(thingPos(pid), where, CONST_ANI_ENERGY)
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

		for i = 1, 3 do
			if(math.random(1,2) == 1) then
				doCreateMonster("Necromancer", getClosestFreeTile(cid, position, true, true), true, false, false)
			end
		end
		for i = 1, 2 do
			if(math.random(1,2) == 1) then
				doCreateMonster("Warlock", getClosestFreeTile(cid, position, true, true), true, false, false)
			end
		end
		
		for i = 1, 4 do
			if(math.random(1,2) == 1) then
				doCreateMonster("Fury", getClosestFreeTile(cid, position, true, true), true, false, false)
			else
				doCreateMonster("Serpent Spawn", getClosestFreeTile(cid, position, true, true), true, false, false)
			end
		end
	end
	return true	
end
