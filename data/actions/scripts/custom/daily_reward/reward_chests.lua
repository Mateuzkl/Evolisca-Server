function onUse(cid, item, frompos, item2, topos)
    --itemsid, count, chance   
    local daily_loot_table = {
[200] = {
    daily_rewards = {{2160, {10, 50},100},
    {40407, {1, 2},100}, -- star coins
    {2663, 1,10}, -- mystic turban
    {8821, 1,10}, -- witchhunter's coat
    {2523, 1,10}, -- blessed shield
    {9932, 1,5}, -- firewalker boots 
    {33278, 1, 1}},-- perfume flacon {Hand of the Inquisition Outfit}   
    levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[600] = {
    daily_rewards = {{2160, {25, 100},100},
    {2157, {2, 6},30}, -- gold nuuget
    {40407, {2, 5},100}, -- star coins
    {33278, 1, 8}, -- perfume flacon {Hand of the Inquisition Outfit}   
    {37463, 1, 10}, --ghost chestplate
    {22397, {1,2}, 10}, -- dream matter (for Cosmetics system)
    {22396, {1,2}, 10}, -- cluster of solaces (for Cosmetics system)
    {40351, 1, 10}}, -- ancestor legs  
    levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[1200] = {
    daily_rewards = {{2157, {3, 10},100},
    {40407, {1, 10},100}, -- star coins
    {33278, 1, 10}, -- perfume flacon {Hand of the Inquisition Outfit}   
    {22397, {1,3}, 10}, -- dream matter (for Cosmetics system)
    {22396, {1,3}, 10}, -- cluster of solaces (for Cosmetics system)
    {28999, {1,3}, 10}, -- fairy wings  (for Cosmetics system)
    {46139, {1,2}, 10}, -- aura coin  (for Cosmetics system)
    {46137, {1,2}, 10}, -- shader token  (for Cosmetics system)
    {42183, {1,2}, 10}}, -- birds coin  (for Cosmetics system),-- wings doll 
    levels_reward = 0
    },
 --***********************************************************************************************************************
--***********************************************************************************************************************
[1800] = {

    daily_rewards = {{2157, {6, 20},100},
    {40407, {5, 20},20}, -- star coins
    {33278, 1, 15}, -- perfume flacon {Hand of the Inquisition Outfit} 
    {22397, {1,5}, 10}, -- dream matter (for Cosmetics system)
    {22396, {1,5}, 10}, -- cluster of solaces (for Cosmetics system)
    {28999, {1,5}, 10}, -- fairy wings  (for Cosmetics system)
    {46139, {1,4}, 10}, -- aura coin  (for Cosmetics system)
    {46137, {1,4}, 10}, -- shader token  (for Cosmetics system)
    {42183, {1,3}, 10}}, -- birds coin  (for Cosmetics system)},-- wings doll 
    levels_reward = 0
    },

    time_to_make_again = 10 * 60 * 60,   -- 20 hours
    storage_checker = PlayerStorageKeys.daily_reward_chest,
    rewards_container_id = 1993
}

    local level = 0
        if getPlayerLevel(cid) >= 200 and getPlayerLevel(cid) <= 599 then
            level = 200
        elseif getPlayerLevel(cid) >= 600 and getPlayerLevel(cid) <= 1199 then
            level = 600
        elseif getPlayerLevel(cid) >= 1200 and getPlayerLevel(cid) <= 1799 then
            level = 1200
        elseif getPlayerLevel(cid) >= 1800 then
            level = 1800
        end

    local item_uid = daily_loot_table[level]
        local daily_t_items = {}
        local rewards_container = doCreateItemEx(daily_loot_table.rewards_container_id, 1)  
        if getPlayerStorageValue(cid, daily_loot_table.storage_checker) > os.time() then
                    doSendMagicEffect(getPlayerPosition(cid), 2)
                    local check_storage = getPlayerStorageValue(cid, daily_loot_table.storage_checker)
                    local check_storage_timer = math.max(check_storage - os.time(), 0)
                    local hours = math.floor(check_storage_timer / (60 * 60))
                    check_storage_timer = check_storage_timer - hours * 60 * 60
                    local minutes = math.floor(check_storage_timer / 60)
                    check_storage_timer = check_storage_timer - minutes * 60
                    local seconds = check_storage_timer
                    local time_msg = string.format("%d hour(s), %d minute(s), %d second(s)", hours, minutes, seconds)
                    return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"You will need to wait for "..time_msg.." before you can claim the reward again.")
              end
        if item_uid then    
                local player_luck = getPlayerStorageValue(cid, PlayerStorageKeys.player_luck)
                    for i = 1, #item_uid.daily_rewards do   
                    local player_chance = item_uid.daily_rewards[i][3] + player_luck
                    if math.random(1, 100) <= player_chance then    
                    if tonumber(item_uid.daily_rewards[i][2]) == nil then
                local ch_i_amount = math.random(item_uid.daily_rewards[i][2][1], item_uid.daily_rewards[i][2][2])
                doAddContainerItem(rewards_container, item_uid.daily_rewards[i][1], ch_i_amount)
                if ch_i_amount > 1 then
                    table.insert(daily_t_items, ch_i_amount .. " " .. getItemInfo(item_uid.daily_rewards[i][1]).name)
                else
                    table.insert(daily_t_items, getItemArticleById(item_uid.daily_rewards[i][1]) .. " " .. getItemInfo(item_uid.daily_rewards[i][1]).name)
                end
            else
                doAddContainerItem(rewards_container, item_uid.daily_rewards[i][1], item_uid.daily_rewards[i][2])
                if item_uid.daily_rewards[i][2] > 1 then
                    table.insert(daily_t_items, item_uid.daily_rewards[i][2] .. " " .. getItemInfo(item_uid.daily_rewards[i][1]).name)
                else
                    table.insert(daily_t_items, getItemArticleById(item_uid.daily_rewards[i][1]) .. " " .. getItemInfo(item_uid.daily_rewards[i][1]).name)
                end
            end
        end
    end
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Daily reward: " .. table.concat(daily_t_items, ", "))
            doPlayerAddItemEx(cid, rewards_container, true)
            local storage_mount = getPlayerStorageValue(cid, PlayerStorageKeys.noble_lion_mount_daily_chest)
            local beastmaster_outfit = getPlayerStorageValue(cid, PlayerStorageKeys.beastmaster_outfit_daily_chest)
     if getPlayerLevel(cid) >= 800 then
        if math.random(1,10000) <= 5 and beastmaster_outfit <= 0 then
        doPlayerAddItem(cid, 46144)
   setPlayerStorageValue(cid, beastmaster_outfit, 1)
    end

     if math.random(1,10000) <= 5 and storage_mount <= 0 then
   doPlayerAddItem(cid, 38915)
   setPlayerStorageValue(cid, storage_mount, 1)
    end
end
            doPlayerSetStorageValue(cid, daily_loot_table.storage_checker, math.floor(os.time() + daily_loot_table.time_to_make_again))
    end
return true
end