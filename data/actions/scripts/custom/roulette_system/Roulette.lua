local config = {
    effect = {CONST_ANI_FIRE, CONST_ME_SOUND_YELLOW, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_WHITE}, -- Effect on the player
    effectReward = {CONST_ANI_FIRE, CONST_ME_SOUND_YELLOW, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_WHITE},  -- Effect on the prize
    effectLever = 10, -- Effect on the lever
    itemId = 46227, -- id of item
    itemId_count = 1, -- Amount of coins to play
    lose = true, -- if there will be an option to not win anything
    itemLose = 29432, -- Item ID that will represent the loss (Note: don't forget to add it to the item list).
    effectLose = 5, -- Effect on the prize when losing
    exaust = 10.0, -- exaust time
    storage = 23113, -- Storage foro exaust
    used_storage = 23114, -- Storage to check if the roulette is being used
    used = 10,
    poss = {
        [1] = {x = 1011, y = 1007, z = 5}, -- POS1 no Map Editor
        [2] = {x = 1010, y = 1007, z = 5}, -- POS2 no Map Editor
        [3] = {x = 1009, y = 1007, z = 5}, -- POS3 no Map Editor 
        [4] = {x = 1008, y = 1007, z = 5}, -- POS4 no Map Editor - Location of the prize
        [5] = {x = 1007, y = 1007, z = 5}, -- POS5 no Map Editor
        [6] = {x = 1006, y = 1007, z = 5},  -- POS5 no Map Editor
        [7] = {x = 1005, y = 1007, z = 5}  -- POS5 no Map Editor
    },
    items = { 
[1] = {id = 41045, chance = 1, count = 1},--- loot potion  
[2] = {id = 41044, chance = 1, count = 1},---exp potion
[3] = {id = 15434, chance = 1, count = 1},-- soul crystal  
[4] = {id = 41046, chance = 1, count = 1},-- remove gem
[5] = {id = 29432, chance = 10, count = 1},-- empty 
[6] = {id = 24301, chance = 1, count = 1},-- recruiter receipt (outfit)
[7] = {id = 24776, chance = 1, count = 1},-- stamina refiller
[8] = {id = 29432, chance = 1, count = 1},-- empty  
[9] = {id = 41100, chance = 1, count = 1},-- Woodland Prince mount    
[10] = {id = 2157, chance = 1, count = 5},-- gold nugget   
[11] = {id = 40407, chance = 1, count = 25},-- star coins  
[12] = {id = 41048, chance = 1, count = 1},--upgrade stone.  
[13] = {id = 41197, chance = 1, count = 1},-- infinity potion 
[14] = {id = 29432, chance = 1, count = 1},--empty  
[15] = {id = 45916, chance = 1, count = 1},-- roulette exp potion 200% exp 
[16] = {id = 46201, chance = 1, count = 1},-- antelope mount  
[17] = {id = 46072, chance = 1, count = 1},-- Tormenter outfit
[18] = {id = 46152, chance = 1, count = 1},-- inactive sun stone 
[19] = {id = 13938, chance = 1, count = 1},-- golden can of oil 
[20] = {id = 33926, chance = 1, count = 1},--artifact crystal.  
[21] = {id = 41197, chance = 1, count = 1},-- infinity potion 
[22] = {id = 40407, chance = 1, count = 25},-- star coins 
[23] = {id = 41046, chance = 1, count = 1},-- remove gem
[24] = {id = 15434, chance = 1, count = 1},-- soul crystal
[25] = {id = 29432, chance = 1, count = 1}-- empty 
    }
}

local slot1, slot2, slot3, slot4, slot5, slot6, slot7

local function cleanTile(item, i)
    doCleanTile(config.poss[i], true)
    doCreateItem(item, 1, config.poss[i])
    return true
end

local function raffle(item)
     if slot6 ~= nil then
        slot7 = slot6
        cleanTile(19669, 7)
        doCreateItem(slot7.id, slot7.count, config.poss[7])
    end
     if slot5 ~= nil then
        slot6 = slot5
        cleanTile(19669, 6)
        doCreateItem(slot6.id, slot6.count, config.poss[6])
    end
    if slot4 ~= nil then
        slot5 = slot4
        cleanTile(19669, 5)
        doCreateItem(slot5.id, slot5.count, config.poss[5])
    end
    if slot3 ~= nil then
        slot4 = slot3
        cleanTile(19669, 4)
        doCreateItem(slot4.id, slot4.count, config.poss[4])
    end
    if slot2 ~= nil then
        slot3 = slot2
        cleanTile(19669, 3)
        doCreateItem(slot3.id, slot3.count, config.poss[3])
    end
    if slot1 ~= nil then
        slot2 = slot1
        cleanTile(19669, 2)
        doCreateItem(slot2.id, slot2.count, config.poss[2])
    end
    slot1 = {id = item.id, count = item.count}
    cleanTile(19669, 1)
    doCreateItem(slot1.id, slot1.count, config.poss[1])
    doSendMagicEffect({x = 1008, y = 1007, z = 5}, 56) 
    return true
end

local function initiateReward(leverPosition, effectCounter)
    if effectCounter < #config.effectReward then
        effectCounter = effectCounter + 1
        if effectCounter == 1 then
            doSendDistanceShoot(config.poss[1], config.poss[4], config.effectReward[1])
            doSendDistanceShoot(config.poss[7], config.poss[4], config.effectReward[1])
        else
            for i = 1, #config.poss do
                doSendMagicEffect(config.poss[i], config.effect[effectCounter])
            end
        end
        addEvent(initiateReward, 333, leverPosition, effectCounter)
        return
    end
end

local function result(uid)
            local playerName = getPlayerName(uid)
            local itemName = getItemInfo(slot4.id).name
            local itemCount = slot4.count
            local itemId = slot4.id
    if isPlayer(uid) then
        if config.lose and slot4.id == config.itemLose then
            doSendMagicEffect(getCreaturePosition(uid), CONST_ME_POFF)
            doSendMagicEffect(config.poss[3], config.effectLose)
            doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_BLUE,"[ROULETTE] Unlucky, try again.!")
            doCreatureSetNoMove(uid, false)
            doTeleportThing(uid, {x = 1006, y = 1004, z = 5})
        else
            initiateReward(leverPosition, 0)
            doPlayerSendTextMessage(uid, MESSAGE_STATUS_CONSOLE_BLUE,"[ROULETTE] You won " .. slot4.count .. " " .. getItemInfo(slot4.id).name .. ". Congratulations!")
            broadcastMessage("[ROULETTE]: The player " .. getPlayerName(uid) .. " won " .. slot4.count .. " " .. getItemInfo(slot4.id).name.. ". Congratulations!", MESSAGE_STATUS_WARNING)
            doPlayerAddItem(uid, slot4.id, slot4.count) 
            doCreatureSetNoMove(uid, false)  
            doSendDistanceShoot({x = 1008, y = 1007, z = 5}, getCreaturePosition(uid), CONST_ANI_FIRE)
            doTeleportThing(uid, {x = 1006, y = 1004, z = 5})
end 
    end 
    return true
end


 --[[To work, it needs to create the script table to connect to the site:
   CREATE TABLE roulette_winners (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_name VARCHAR(255),
   item_name VARCHAR(255),
    item_count INT,
    win_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );]]

function onUse(cid, item, pos, itemEx, posEx)
    if item.itemid == 1945 then
        doTransformItem(item.uid, item.itemid + 1)
    elseif item.itemid == 1946 then
        doTransformItem(item.uid, item.itemid - 1)
    end

    if getGlobalStorageValue(config.used_storage) <= os.time() then
        if not exhaustion.check(cid, config.storage) then
                if(getPlayerItemCount(cid, config.itemId) >= config.itemId_count) then
                local rand = math.random(10, 30)
                doSendMagicEffect(pos, config.effectLever)
                setGlobalStorageValue(config.used_storage, rand + 5 + os.time())
                exhaustion.set(cid, config.storage, rand)
                doPlayerRemoveItem(cid, config.itemId, config.itemId_count)
                doCreatureSetNoMove(cid, true)
                local loop = 0
                slot1, slot2, slot3, slot4, slot5, slot6, slot7 = nil, nil, nil, nil, nil, nil, nil

                for i = 1, #config.poss do
                        cleanTile(19669, i)
                end

                while rand >= loop do
                    local roll = math.random(1, 100)
                    local index = math.random(#config.items)
                    if roll <= config.items[index].chance then
                        local item = config.items[index]
                        loop = loop + 1
                        addEvent(function() raffle(item) end, loop * 1000)
                        doSendMagicEffect({x = 1008, y = 1007, z = 5}, 56) 
                    end
                end
                addEvent(function() result(cid) end, (rand + 2) * 1000)
            else
                doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
                doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"[ROULETTE] You must have " .. config.itemId_count .. " " .. getItemInfo(config.itemId).name .. " in the backpack!")
            end
        else
            doSendMagicEffect(pos, CONST_ME_POFF)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR,"Exhaustion, wait " .. exhaustion.get(cid, config.storage) .. " seconds to use the roulette again!")
            return false
        end
        return true
    else
        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[ROULETTE] Roulette in progress, please wait for it to finish before starting again.")
    end
    return true
end

