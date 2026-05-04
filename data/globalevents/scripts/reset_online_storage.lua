function onTime()
  local dayNow = os.date("%d")
 for _, pid in ipairs(getPlayersOnline()) do
        local todayStorage = getCreatureStorage(pid, PlayerStorageKeys.what_is_task_repeat_date)
         if (tonumber(dayNow) ~=  tonumber(todayStorage)) then
            doCreatureSetStorage(pid, PlayerStorageKeys.what_is_task_repeat_date, dayNow) 
            doCreatureSetStorage(pid, PlayerStorageKeys.daily_reward_again, 0)
            doCreatureSetStorage(pid, PlayerStorageKeys.daily_reward_chest, 0)
            doCreatureSetStorage(pid, PlayerStorageKeys.dungeons_Today, 0) 
            for i = 48951, 49050 do
            doCreatureSetStorage(pid, i, 0)
        end
    end      
  end
    return true
end