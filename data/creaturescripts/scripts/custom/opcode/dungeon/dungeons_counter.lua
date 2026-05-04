local creatures = {
        "desert amazon", "desert slime", "elementalist",
        "vampire bride", "vampire","crypt shambler",
        "shaburak lord", "shaburak prince","shaburak demon",
        "frost drake", "frost servant","frost soul",
        "kongra", "merklin","sibang",
        "slaved dragon","dragon tamer","toothless",
        "forest fury","leaf golem","wilting leaf golem",
        "blue efreet","red efreet","green efreet",
        "acolyte of the cult","adept of the cult","novice of the cult",
        "minotaur crusader","minotaur wizard","minotaur marksman",
        "diremaw [lv. 1000]", "frazzlemaw [lv. 1000]","guzzlemaw [lv. 1000]","hideous fungus [lv. 1000]","silencer [lv. 1000]","tunnel tyrant [lv. 1000]"
    }

local loot_table = { 
    [1] = {
        dung_rewards = {{25376, {1, 2},100},{2160, {10, 30},100},{40407, {1, 2},20},{41048, 1, 10},{25380, 1, 10},{13247, 1, 10}},-- itemsid, count, chance
        kick_pos = {x = 1000, y = 1000, z = 7},
        levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
    [2] = {
        dung_rewards = {{25376, {1, 2},100},{2160, {25, 75},100},{40407, {1, 4},29},{41048, 1, 20},{25380, 1, 10},{13508, 1, 18}},-- itemsid, count, chance
        kick_pos = {x = 1000, y = 1000, z = 7},
        levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
    [3] = {
    dung_rewards = {{25376, {3, 3},100},{2157, {2, 5},100},{40407, {2, 5},35},{41048, 1, 25},{25380, {1, 2}, 10},{18447, 1, 20},{42422, 1, 10}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
    [4] = {
    dung_rewards = {{25376, {4, 4},100},{2157, {3, 8},100},{40407, {3, 7},40},{41048, 1, 25},{25380, {1, 2}, 15},{18448, 1, 20},{42422, 1, 10}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[5] = {
    dung_rewards = {{25376, {5, 5},100},{2157, {5, 12},100},{40407, {5, 10},45},{41048, 1, 30},{25380, {1, 3}, 20},{40427, 1, 10},{43468, 1, 10},{42422, 1, 10}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 1
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[6] = {
    dung_rewards = {{25376, {6, 6},100},{2157, {5, 12},100},{40407, {5, 10},45},{41048, 1, 30},{25380, {1, 3}, 20},{45933, 1, 10},{29033, 1, 10},{42422, 1, 10}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 1
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[7] = {
    dung_rewards = {{25376, {7, 7},100},{2157, {5, 12},100},{40407, {5, 10},45},{41048, 1, 30},{25380, {1, 3}, 20},{45754, 1, 8},{41270, 1, 7},{45757, 1, 10},{40866, 1, 10},{42422, 1, 10}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 1
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[8] = {
    dung_rewards = {{25376, {8, 8},100},{2157, {5, 12},100},{40407, {5, 10},45},{41048, 1, 30},{25380, {1, 3}, 20},{11115, 1, 8},{10503, 1, 7},{10133, 1, 10},{10136, 1, 10},{10124, 1, 10},{42422, 1, 10}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 1
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[9] = {
    dung_rewards = {{25376, {10, 10},100},{2157, {5, 12},100},{40407, {5, 10},45},{41048, 1, 30},{25380, {1, 3}, 20},{32014, 1, 8},{36407, 1, 7},{42422, 1, 10}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 1
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[10] = {
    dung_rewards = {{25376, {10, 15},100},{2157, {15, 20},100},{40407, {15, 20},100},{42394, 1, 100}},-- itemsid, count, chance
    kick_pos = {x = 1000, y = 1000, z = 7},
    levels_reward = 1
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
    rewards_container_id = 9077
}

function onDeath(cid, corpse, deathList)
    if isPlayer(cid) then
        return true
    end

    local party = getPlayerParty(deathList[1])
    local members = {deathList[1]}
    if(party) then
            members = getPartyMembers(party)
            end
    if isInArray(creatures, getCreatureName(cid):lower()) then
        for _, pid in ipairs(members) do
        local kill_counter = PlayerStorageKeys.dungeons_kill_counter
        local number_of_kills = PlayerStorageKeys.number_of_kills
        local total = (getCreatureStorage(pid, number_of_kills) - getCreatureStorage(pid, kill_counter)) -1
        if(total >= 1) then
                doSendAnimatedText(thingPos(cid), total.." left!", COLOR_YELLOW)
        end
        if getCreatureStorage(pid, kill_counter) < getCreatureStorage(pid, number_of_kills) then
            doCreatureSetStorage(pid, kill_counter, getCreatureStorage(pid, kill_counter) + 1)
        end
        if getCreatureStorage(pid, DUNGEON_COUNTER_STOR) == -1 then
            doCreatureSetStorage(pid, DUNGEON_COUNTER_STOR, 0)
        end
        doCreatureSetStorage(pid, DUNGEON_COUNTER_STOR, getCreatureStorage(pid, DUNGEON_COUNTER_STOR) + 1)
    local loot_check = getCreatureStorage(pid, PlayerStorageKeys.player_run_dungeon)
    local item_uid = loot_table[loot_check]
    local deep_t_items = {}
        if item_uid then
        if getCreatureStorage(pid, kill_counter) >= getCreatureStorage(pid, number_of_kills) then
            local rewards_container = doCreateItemEx(loot_table.rewards_container_id, 1)  
            local player_luck = getPlayerStorageValue(pid, PlayerStorageKeys.player_luck)  
                    for i = 1, #item_uid.dung_rewards do   
            local player_chance = item_uid.dung_rewards[i][3] + player_luck 
                    if math.random(1, 100) <= player_chance then    
                    if tonumber(item_uid.dung_rewards[i][2]) == nil then
                local ch_i_amount = math.random(item_uid.dung_rewards[i][2][1], item_uid.dung_rewards[i][2][2])
                doAddContainerItem(rewards_container, item_uid.dung_rewards[i][1], ch_i_amount)
                if ch_i_amount > 1 then
                    table.insert(deep_t_items, ch_i_amount .. " " .. getItemInfo(item_uid.dung_rewards[i][1]).name)
                else
                    table.insert(deep_t_items, getItemArticleById(item_uid.dung_rewards[i][1]) .. " " .. getItemInfo(item_uid.dung_rewards[i][1]).name)
                end
            else
                doAddContainerItem(rewards_container, item_uid.dung_rewards[i][1], item_uid.dung_rewards[i][2])
                if item_uid.dung_rewards[i][2] > 1 then
                    table.insert(deep_t_items, item_uid.dung_rewards[i][2] .. " " .. getItemInfo(item_uid.dung_rewards[i][1]).name)
                else
                    table.insert(deep_t_items, getItemArticleById(item_uid.dung_rewards[i][1]) .. " " .. getItemInfo(item_uid.dung_rewards[i][1]).name)
                end
            end
        end
    end
        doPlayerSendTextMessage(pid, MESSAGE_INFO_DESCR, "Dungeon Loot: " .. table.concat(deep_t_items, ", "))
		local weight = getItemWeight(rewards_container)
		local playerCap = getPlayerFreeCap(pid)
		if playerCap > weight then
			doPlayerAddItemEx(pid, rewards_container, true)
		else
			doPlayerSendMailByName(getCreatureName(pid), rewards_container, 1)
			doPlayerSendTextMessage(pid, MESSAGE_INFO_DESCR, "You didn't have enough cap, so the reward is transferred to depot.")
		end
                    if item_uid.levels_reward >= 1 then
                    doPlayerAddLevel(pid, item_uid.levels_reward)
                    end
                    
            doCreatureSetStorage(pid, PlayerStorageKeys.player_in_dungeon, 0)
            doCreatureSetStorage(pid, PlayerStorageKeys.player_run_dungeon, 0)
            doCreatureSetStorage(pid, PlayerStorageKeys.time_in_dungeon, 0)
			deleteMonstersSummoned_DUNG(getCreatureStorage(pid, PlayerStorageKeys.dset_id), getCreatureStorage(pid, PlayerStorageKeys.droom_id))
			doCreatureSetStorage(pid, PlayerStorageKeys.dset_id, -1)
			doCreatureSetStorage(pid, PlayerStorageKeys.droom_id, -1)
            doTeleportThing(pid, item_uid.kick_pos, false)
             local test = {
   name = "dungeon",
   duration = 0
}
doSendPlayerExtendedOpcode(pid,136, json.encode({action = "start", data = test}))
                end
            end  
        end       
     end
    return true
end
