local config = {
    lottery_hour = "4 hours",
    rewards_id = {
        {40407, 20, 20}, -- star coins
        {25380, 2, 10},  -- talent token
        {22396, 3, 15},  -- cluster of solaces
        {22397, 3, 15},  -- dream matter
        {41051, 2, 5},   -- super upgrade gem
        {2157, 5, 50},   -- Gold Nugget
        {24776, 1, 10},   -- stamina refiller
        {46227, 1, 25},  -- roulette token
        {41044, 1, 25},  -- exp potion
        {41045, 1, 25},  -- loot potion
        {45940, 1, 25},  -- healing potion
        {45939, 1, 25},  -- damage reduction potion
        {45938, 1, 25},  -- damage increase potion 
        {45944, 1, 25},  -- penetration potion
        {{40998, 40999, 41000, 41001, 41002, 41003, 41004, 41005, 41006, 41007, 41008}, 1, 10} -- random doll
    },
    min_level = 600,
    required_storage = 785423
}

local function getRandomReward()
    local totalWeight = 0
    for i = 1, #config.rewards_id do
        totalWeight = totalWeight + config.rewards_id[i][3]
    end

    local pick = math.random(totalWeight)
    local accumulated = 0
    for i = 1, #config.rewards_id do
        local reward = config.rewards_id[i]
        accumulated = accumulated + reward[3]
        if pick <= accumulated then
            if type(reward[1]) == "table" then
                local randomId = reward[1][math.random(#reward[1])]
                return {randomId, reward[2]}
            else
                return reward
            end
        end
    end
end

function onThink(interval, lastExecution)
    if getWorldCreatures(0) <= 0 then return true end

    local eligible = {}
    for _, pid in ipairs(getPlayersOnline()) do
        if getPlayerAccess(pid) <= 2 and getPlayerLevel(pid) >= config.min_level and getCreatureStorage(pid, config.required_storage) <= 0 then
            table.insert(eligible, pid)
        end
    end

    if #eligible == 0 then return true end

    local winner = eligible[math.random(#eligible)]
    local reward = getRandomReward()
    if not reward then return true end

    doPlayerAddItem(winner, reward[1], reward[2])
    local itemName = getItemNameById(reward[1]) or "unknown item"
    local msg = string.format("[Lottery System] Winner: %s, Reward: %s%s! Congratulations! (Next Lottery in %s)",
        getCreatureName(winner),
        reward[2] > 1 and reward[2] .. " " or "",
        itemName,
        config.lottery_hour
    )
    doBroadcastMessage(msg)
    return true
end
