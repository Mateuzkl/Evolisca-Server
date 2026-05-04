function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if not isPlayer(cid) then
        return
    end

	if(getCreatureStorage(cid, PlayerStorageKeys.in_daily_reward) > 0) then
       doPlayerSetStorageValue(cid, PlayerStorageKeys.in_daily_reward, 2)	 
       doPlayerSetStorageValue(cid, PlayerStorageKeys.room_id, getCreaturePosition(cid).z)	 
       doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false)
       local test = {
   name = "daily reward",
   duration = 0
}
doSendPlayerExtendedOpcode(cid,136, json.encode({action = "start", data = test}))
    end
    return true
end