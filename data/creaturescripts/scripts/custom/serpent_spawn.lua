function onKill(cid, target)
    if (isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))
        local chance = math.random(1, 100)
        local pos = getCreaturePosition(target)  -- Corrected function name
        if (name == "serpent spawn") then -- right creature
            --if (getCreatureStorage(cid, DailyTasksLib.tasksStorage) >= 1) then
                if (chance < 3) then
                    doGratz(cid)
                    doCreateMonster("Andras", pos, false, true)
                end
            end
        end
    --end
    return true
end
