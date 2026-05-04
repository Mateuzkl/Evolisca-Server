function onThink(cid, interval)
	if not isPlayer(cid) then
        return true
    end
	local playerIp = getPlayerIp(cid)
	local xPos = getPlayerStorageValue(cid, PlayerStorageKeys.bossInside)
	if xPos < 0 or playerIp ~= 0 then
		return true
	end
		if xPos > 0 then
			removeIpFromBossList(cid, playerIp, xPos)
			doTeleportThing(cid, {x = 1000, y = 1000, z = 7})
		end
	  return true
end