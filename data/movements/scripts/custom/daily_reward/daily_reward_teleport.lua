function onStepIn(cid, item, position, fromPosition)
    if isPlayer(cid) then
        --[[local dayNow = os.date("%d")
        local todayStorage = getCreatureStorage(cid, PlayerStorageKeys.what_is_daily_reward_date)
         if (tonumber(dayNow) ~=  tonumber(todayStorage)) then
            doCreatureSetStorage(cid, PlayerStorageKeys.what_is_daily_reward_date, dayNow) 
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_again, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_chest, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.dungeons_Today, 0) 
            for i = 48951, 49012 do
            doCreatureSetStorage(cid, i, 0)
        end 
    end]]--
        sendCatacombWindowDaily(cid)
    end
    return true
end