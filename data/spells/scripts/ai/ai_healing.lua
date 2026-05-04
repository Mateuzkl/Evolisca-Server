function onCastSpell(cid, var)
	if(getCreatureHealth(cid) < getCreatureMaxHealth(cid) * 0.9 or exhaustion.check(cid, "spellExh")) then
		return true
	end

	local friends = {}
	local specs = getSpectators(thingPos(cid), 7, 5, false)

	if(specs) then
		for _, pid in ipairs(specs) do
			if(isMonster(pid)) then
				table.insert(friends, pid)
			end
		end
	end

	local target = nil

	for _, pid in ipairs(friends) do
		if(cid ~= pid and getCreatureHealth(pid) < getCreatureMaxHealth(pid) * 0.9) then
			if(target == nil) then
				target = pid
			else
				if(math.random(1,#friends) == 2) then
					target = pid
				end
			end
		end
	end

	if(target ~= nil) then
		if(not exhaustion.check(cid, "spellExh")) then
			exhaustion.set(cid, "spellExh", 1) --1500
			doSendDistanceShoot(thingPos(cid), thingPos(target), CONST_ANI_SMALLHOLY)
			doTargetCombatHealth(cid, target, COMBAT_DIVINE, 1000, 1680, CONST_ME_MAGIC_BLUE)
		end
	end

	return true
end 
