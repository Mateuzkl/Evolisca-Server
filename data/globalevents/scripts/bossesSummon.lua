local weekly = {
    ["Sunday"] = "Frostbite Leviathan", 
    ["Tuesday"] = "Gaze of The Abyss", 
    ["Thursday"] = "Skalon", 
    ["Friday"] = "Hunter of Zviath", 
}

local newBosses = {
    ["Frostbite Leviathan"] = GlobalStorageKeys.leviathan_boss,
    ["Gaze of The Abyss"] = GlobalStorageKeys.gaze_boss,
    ["Hunter of Zviath"] = GlobalStorageKeys.zviath_boss,
    ["Skalon"] = GlobalStorageKeys.skalon_boss,
}

local weeklyBossesPos = {x = 819, y = 877, z = 7}
local weeklySpawnString = " makes his weekly appearance at the dimensional portal!"

function removeWeeklyBoss(bossName, bossStorage)
    local boss = getCreatureByName(bossName)
    if boss then
        doRemoveCreature(boss)
        doSetStorage(bossStorage, 0)
        doBroadcastMessage("[Boss]: " .. bossName .. " has been removed from the dimensional portal!")
    end
end

function onThink(interval)
    local current_time = os.time()
    local current_date_table = os.date("*t", current_time)

    -- Extract the hour component
    local hour = current_date_table.hour
    local min = current_date_table.min

    local weekday = os.date("%A", current_time)
    if hour == 22 and weekly[weekday] ~= nil and getStorage(newBosses[weekly[weekday]]) ~= 1 then
        local cid = doCreateMonster(weekly[weekday], weeklyBossesPos, false, false)
        if cid then
            local text = weekly[weekday] .. weeklySpawnString
            doBroadcastMessage(text)
            for _, name in pairs(weekly) do
                if name ~= weekly[weekday] then
                    doSetStorage(newBosses[name], -1)
                end
            end
            doSetStorage(newBosses[weekly[weekday]], 1)
            -- Schedule removal of the boss after a certain amount of time (e.g., 2 hours)
            addEvent(removeWeeklyBoss, 2 * 60 * 60 * 1000, weekly[weekday], newBosses[weekly[weekday]])
        end
        return true
    end

    return true
end
