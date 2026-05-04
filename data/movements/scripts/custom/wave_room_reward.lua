local COMMON_REWARDS = {
    {id = 40407, count = 100, chance = 50},
    {id = 46227, count = 1, chance = 20},
    {id = 40833, count = 1, chance = 20},
    {id = 24776, count = 1, chance = 20},
    {id = 40998, count = 1, chance = 20},
    {id = 40999, count = 1, chance = 20},
    {id = 41000, count = 1, chance = 20},
    {id = 41001, count = 1, chance = 20},
    {id = 41002, count = 1, chance = 20},
    {id = 41003, count = 1, chance = 20},
    {id = 41004, count = 1, chance = 20},
    {id = 41005, count = 1, chance = 20},
    {id = 41006, count = 1, chance = 20},
    {id = 41007, count = 1, chance = 20},
    {id = 41008, count = 1, chance = 20},
    {id = 46047, count = 1, chance = 20},
    {id = 46048, count = 1, chance = 20},
    {id = 46049, count = 1, chance = 20},
    {id = 46050, count = 1, chance = 20}
}

local SPECIAL_REWARDS = {
    {id = 46125, count = 1, chance = 5},
    {id = 46126, count = 1, chance = 5},
    {id = 46127, count = 1, chance = 5},
    {id = 46128, count = 1, chance = 5}
}

local STORAGE_REWARD = PlayerStorageKeys.player_enter_waves_area

function getOneRewardFromList(cid, rewardList)
    local shuffled = {}
    for i = 1, #rewardList do
        table.insert(shuffled, rewardList[i])
    end
    -- Shuffle list
    for i = #shuffled, 2, -1 do
        local j = math.random(i)
        shuffled[i], shuffled[j] = shuffled[j], shuffled[i]
    end
    -- Try to win one
    for _, item in ipairs(shuffled) do
        if math.random(100) <= item.chance then
            doPlayerAddItem(cid, item.id, item.count)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You got: " .. item.count .. "x " .. getItemNameById(item.id))
            return true
        end
    end
    return false
end

function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then return true end

    if getCreatureStorage(cid, STORAGE_REWARD) >= os.time() then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_SMALL, "You already received a reward recently.")
        doTeleportToTemple(cid)
        return true
    end

    local level = getPlayerLevel(cid)
    local rewardGiven = false

    -- Try special rewards first (if eligible)
    if level >= 2000 and level <= 3500 then
        rewardGiven = getOneRewardFromList(cid, SPECIAL_REWARDS)
    end

    -- If no special reward, try common
    if not rewardGiven then
        rewardGiven = getOneRewardFromList(cid, COMMON_REWARDS)
    end

    -- Final message if nothing was won
    if not rewardGiven then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You did not receive any reward this time.")
    else
        doCreatureSetStorage(cid, PlayerStorageKeys.how_many_done_wave_room, getCreatureStorage(cid, PlayerStorageKeys.how_many_done_wave_room) + 1)
    end

    doCreatureSetStorage(cid, STORAGE_REWARD, os.time() + 3600) -- prevent re-entry for 1 hour
    doTeleportToTemple(cid)
    return true
end
