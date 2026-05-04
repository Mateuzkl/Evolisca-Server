local events = {}

local function addReward(cid, rewardId)
    if not isPlayer(cid) then
        return
    end 
    if  getPlayerLevel(cid) >= 100 then
	if getCreatureStorage(cid, PlayerStorageKeys.online_bounes_reward_time) == 120  then 
   doCreatureSetStorage(cid, PlayerStorageKeys.online_bounes_reward_time, 0)
   doCreatureSetStorage(cid, PlayerStorageKeys.online_bounes_reward, getCreatureStorage(cid, PlayerStorageKeys.online_bounes_reward) + 1)
   doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have received 1 Evolisca loyalty point for being online for 30 minutes, Current stock: ["..getCreatureStorage(cid, PlayerStorageKeys.online_bounes_reward) .."]")
  end
	 
     doCreatureSetStorage(cid, PlayerStorageKeys.online_bounes_reward_time, getCreatureStorage(cid, PlayerStorageKeys.online_bounes_reward_time) + 1)
	 events[cid] = addEvent(addReward, 15 * 1000, cid, rewardId + 1)
    end
    return true
end

function onLogin(cid)
    events[cid] = addEvent(addReward, 15* 1000, cid, 1)
    return true
end

function onLogout(cid)
    if events[cid] then
        stopEvent(events[cid])
        events[cid] = nil
    end

    if(getCreatureStorage(cid, PlayerStorageKeys.player_in_dungeon) > 0) then
        doCreatureSetStorage(cid, PlayerStorageKeys.player_run_dungeon, 0)
        doCreatureSetStorage(cid, PlayerStorageKeys.player_in_dungeon, 0)
        doCreatureSetStorage(cid, PlayerStorageKeys.time_in_dungeon, 0)
		deleteMonstersSummoned_DUNG(getCreatureStorage(cid, PlayerStorageKeys.dset_id), getCreatureStorage(cid, PlayerStorageKeys.droom_id))
		doCreatureSetStorage(cid, PlayerStorageKeys.dset_id, -1)
		doCreatureSetStorage(cid, PlayerStorageKeys.droom_id, -1)
        doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false)
    end

    if(getCreatureStorage(cid, PlayerStorageKeys.in_daily_reward) > 0) then
       doPlayerSetStorageValue(cid, PlayerStorageKeys.in_daily_reward, 0)
	   deleteMonstersSummoned_Daily(getCreaturePosition(cid).z)
       doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false)
		doPlayerSetStorageValue(cid, PlayerStorageKeys.room_id, -1)
    end
    return true
end