local config_table = {
    Day = tonumber(os.date("%w")),  -- Current day as a number (0 = Sunday, 6 = Saturday)
    TakenReward = 0,  -- Default to 0 (no reward taken)
    DAILY_REWARDS = {
        
        {ClientID = 14021, Count = 1},
        {ClientID = 19204, Count = 1},
        {ClientID = 3043, Count = 10}, 
        {ClientID = 3043, Count =50},
        {ClientID = 36228, Count = 1},
        {ClientID = 3040, Count = 1},
        {ClientID = 3040, Count = 2}
        
    },
	st = os.time(),
}

-- Define storage keys for checking reward status
local DAILY_REWARD_STORAGE = PlayerStorageKeys.daily_reward_module

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if getPlayerLevel(cid) < 500 then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have a high enough level to start calim your rewards. The level requirement is 500.")
    end 

    local currentDay = tonumber(os.date("%w"))
    config_table.Day = currentDay

    local lastRewardDay = getPlayerStorageValue(cid, DAILY_REWARD_STORAGE)
    if lastRewardDay == currentDay then
        config_table.TakenReward = 1
    else
        config_table.TakenReward = 0 
    end

    local jsonData = json.encode({
        action = "OpenDailyWindow",
        data = config_table
    })

    -- Send JSON data to client
    doSendPlayerExtendedOpcode(cid, 207, jsonData)

    return true
end