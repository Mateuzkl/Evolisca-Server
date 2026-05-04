function onStepIn(cid, item, position, fromPosition)
	if not isPlayer(cid) then
        return true
    end 
	local playerIp = getPlayerIp(cid)
	local xPos = getPlayerStorageValue(cid, PlayerStorageKeys.bossInside)
	removeIpFromBossList(cid, playerIp, xPos)
end