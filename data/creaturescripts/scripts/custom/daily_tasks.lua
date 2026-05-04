function onKill(cid, target, damage, flags)
    dofile('data/lib/custom_daily_tasks.lua')
    DailyTasksLib:onKill(cid, target, damage, flags)
    return true
end
