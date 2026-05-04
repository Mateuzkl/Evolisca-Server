function onThink(cid, interval)
	if not isPlayer(cid) then
        return true
    end
	if getPlayerStorageValue(cid, PlayerStorageKeys.in_daily_reward) ~= 2 then
		return true
	end
		doPlayerSetStorageValue(cid, PlayerStorageKeys.in_daily_reward, 0)
		deleteMonstersSummoned_Daily(getPlayerStorageValue(cid, PlayerStorageKeys.room_id))
		doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false)
		doPlayerSetStorageValue(cid, PlayerStorageKeys.room_id, -1)
	  return true
end