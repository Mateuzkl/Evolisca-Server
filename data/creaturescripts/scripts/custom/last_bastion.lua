function onDeath(cid, corpse, deathList)
	local name = getCreatureName(cid)
	for _, pid in ipairs(deathList) do
		if(isPlayer(pid) and name == getCreatureName(pid)) then
			local tmp = thingPos(corpse.uid)
			doSendMagicEffect(tmp, CONST_ME_YALAHARIGHOST)
			doSendMagicEffect(thingPos(pid), CONST_ME_YALAHARIGHOST)
			doCreatureSetStorage(pid, "facedHimself", 1)
			addEvent(doSendDistanceShoot, 750, tmp, thingPos(pid), CONST_ANI_DEATH)
			break
		end
	end
	return true
end
