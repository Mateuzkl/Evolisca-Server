local config = {
    -- lord heskel {arachnophobica hunt spot}
    [63512] = {
        bossName = "Lord Heskel",
        bossMinPlayers = 4, -- min players to start the boss fight
        message = "You have 30 minutes to kill the boss or you will kicked out.",   -- message you get once you enter the boss room
        itemsToCheck = {{40904, 1}, {40407, 40}},    -- items needed to fight the boss
        itemsMessage = "(1 golden token and 40 star coins)",
        time = 30 * 60,    -- 20 mins time to fight the boss again
        timeStorage = PlayerStorageKeys.lord_heskel_time_storage, -- time storage
        cooldown_storage = PlayerStorageKeys.lord_heskel_cooldown_storage,
        playersRoomFromPos = {x = 251, y = 1188, z = 5},  -- players room from pos
        playersRoomToPos = {x = 268, y = 1202, z = 5},    -- players room to pos
        bossRoomFromPos = {x = 207, y = 1060, z = 7}, -- boss room from pos
        bossRoomToPos = {x = 243, y = 1091, z = 7},   -- boss room to pos
        kickPos = {x = 259, y = 1184, z = 6}, -- kick pos
        bossPos = {x = 227, y = 1083, z = 7}, -- boss pos
        playersNewPos = {x = 226, y = 1069, z = 7},    -- new pos of players
        fightTime = 25 * 60 * 1000, -- 15 mins then 5 mins after warning
        fightTimeWarning = 5 * 60 * 1000 -- 5 mins before the end
    },
    [63513] = {
        bossName = "Omrafir",
        bossMinPlayers = 4, -- min players to start the boss fight
        message = "You have 30 minutes to kill the boss or you will kicked out.",   -- message you get once you enter the boss room
        itemsToCheck = {{40904, 1}, {40407, 40}},    -- items needed to fight the boss
        itemsMessage = "(1 golden token and 40 star coins)",
        time = 30 * 60,    -- 20 mins time to fight the boss again
        timeStorage = PlayerStorageKeys.omrafir_time_storage, -- time storage
        cooldown_storage = PlayerStorageKeys.omrafir_cooldown_storage,
        playersRoomFromPos = {x = 2695, y = 515, z = 7},  -- players room from pos
        playersRoomToPos = {x = 2721, y = 538, z = 7},    -- players room to pos
        bossRoomFromPos = {x = 2693, y = 556, z = 7}, -- boss room from pos
        bossRoomToPos = {x = 2722, y = 577, z = 7},   -- boss room to pos
        kickPos = {x = 2605, y = 562, z = 7}, -- kick pos
        bossPos = {x = 2708, y = 562, z = 7}, -- boss pos
        playersNewPos = {x = 2706, y = 569, z = 7},    -- new pos of players
        fightTime = 25 * 60 * 1000, -- 15 mins then 5 mins after warning
        fightTimeWarning = 5 * 60 * 1000 -- 5 mins before the end
    },
    [63514] = {
        bossName = "Golden Champion",
        bossMinPlayers = 1, -- min players to start the boss fight
        message = "You have 30 minutes to kill the boss or you will kicked out.",   -- message you get once you enter the boss room
        itemsToCheck = {{40904, 1}, {40407, 40}},    -- items needed to fight the boss
        itemsMessage = "(1 golden token and 40 star coins)",
        time = 30 * 60,    -- 20 mins time to fight the boss again
        timeStorage = PlayerStorageKeys.golden_champion_time_storage, -- time storage
        cooldown_storage = PlayerStorageKeys.golden_champion_cooldown_storage,
        playersRoomFromPos = {x = 2480, y = 463, z = 11},  -- players room from pos
        playersRoomToPos = {x = 2510, y = 500, z = 11},    -- players room to pos
        bossRoomFromPos = {x = 2454, y = 467, z = 12}, -- boss room from pos
        bossRoomToPos = {x = 2487, y = 496, z = 12},   -- boss room to pos
        kickPos = {x = 2502, y = 482, z = 10}, -- kick pos
        bossPos = {x = 2469, y = 489, z = 12}, -- boss pos
        playersNewPos = {x = 2470, y = 475, z = 12},    -- new pos of players
        fightTime = 25 * 60 * 1000, -- 15 mins then 5 mins after warning
        fightTimeWarning = 5 * 60 * 1000 -- 5 mins before the end
    },
    [63515] = {
        bossName = "Gaz'Haragoth",
        bossMinPlayers = 1, -- min players to start the boss fight
        message = "You have 30 minutes to kill the boss or you will kicked out.",   -- message you get once you enter the boss room
        itemsToCheck = {{40904, 1}, {40407, 40}},    -- items needed to fight the boss
        itemsMessage = "(1 golden token and 40 star coins)",
        time = 30 * 60,    -- 20 mins time to fight the boss again
        timeStorage = PlayerStorageKeys.GazHaragoth_time_storage, -- time storage
        cooldown_storage = PlayerStorageKeys.GazHaragoth_cooldown_storage,
        playersRoomFromPos = {x = 2382, y = 470, z = 11},  -- players room from pos
        playersRoomToPos = {x = 2405, y = 494, z = 11},    -- players room to pos
        bossRoomFromPos = {x = 2399, y = 470, z = 12}, -- boss room from pos
        bossRoomToPos = {x = 2435, y = 499, z = 12},   -- boss room to pos
        kickPos = {x = 2589, y = 442, z = 10}, -- kick pos
        bossPos = {x = 2417, y = 493, z = 12}, -- boss pos
        playersNewPos = {x = 2416, y = 478, z = 12},    -- new pos of players
        fightTime = 25 * 60 * 1000, -- 15 mins then 5 mins after warning
        fightTimeWarning = 5 * 60 * 1000 -- 5 mins before the end
    },
[63516] = {
        bossName = "Arachnid Queen",
        bossMinPlayers = 1, -- min players to start the boss fight
        message = "You have 30 minutes to kill the boss or you will kicked out.",   -- message you get once you enter the boss room
        itemsToCheck = {{40904, 1}, {40407, 40}},    -- items needed to fight the boss
        itemsMessage = "(1 golden token and 40 star coins)",
        time = 30 * 60,    -- 20 mins time to fight the boss again
        timeStorage = PlayerStorageKeys.arachnid_queen_time_storage, -- time storage
        cooldown_storage = PlayerStorageKeys.arachnid_queen_cooldown_storage,
        playersRoomFromPos = {x = 2364, y = 381, z = 7},  -- players room from pos
        playersRoomToPos = {x = 2368, y = 385, z = 7},    -- players room to pos
        bossRoomFromPos = {x = 2300, y = 324, z = 7}, -- boss room from pos
        bossRoomToPos = {x = 2335, y = 357, z = 7},   -- boss room to pos
        kickPos = {x = 2374, y = 380, z = 7}, -- kick pos
        bossPos = {x = 2318, y = 333, z = 7}, -- boss pos
        playersNewPos = {x = 2315, y = 347, z = 7},    -- new pos of players
        fightTime = 25 * 60 * 1000, -- 15 mins then 5 mins after warning
        fightTimeWarning = 5 * 60 * 1000 -- 5 mins before the end
    }
}

local function isInPosBS(playerPos, fromPos, toPos)
    if playerPos.x >= fromPos.x and playerPos.x <= toPos.x then
        if playerPos.y >= fromPos.y and playerPos.y <= toPos.y then
            if playerPos.z >= fromPoas.z and playerPos.z <= toPos.z then
                return true
            end
        end
    end

    return false
end

function onUse(cid, item, frompos, item2, topos)
    if isPlayer(cid) then
        local item_uid = config[item.uid]
        if item_uid then
            local playersFromPos = item_uid.playersRoomFromPos
            local playersToPos = item_uid.playersRoomToPos
            local bossFromPos = item_uid.bossRoomFromPos
            local bossToPos = item_uid.bossRoomToPos
            if item.itemid == 1945 then
                local iToCheck = item_uid.itemsToCheck
                for _x = playersFromPos.x, playersToPos.x do
                    for _y = playersFromPos.y, playersToPos.y do
                        for _z = playersFromPos.z, playersToPos.z do
                            creatureca = getTopCreature({x = _x, y = _y, z = _z})
                            if (isPlayer(creatureca.uid)) then
                                for i = 1, #iToCheck do
                                    if not (getPlayerItemCount(creatureca.uid, iToCheck[i][1]) >= iToCheck[i][2]) then
                                        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, "..getCreatureName(creatureca.uid).." doesn't have the required items to enter the boss room. "..item_uid.itemsMessage.."")
                                        return true
                                    end
                                end
                            end
                        end
                    end
                end
                local playersRoom = 0
                local player = {}
                for x = playersFromPos.x, playersToPos.x do
                    for y = playersFromPos.y, playersToPos.y do
                        for z = playersFromPos.z, playersToPos.z do
                            local playersPos = {x = x, y = y, z = z, stackpos = 253}
                            local players = getThingfromPos(playersPos)
                            if players.itemid > 0 then
                                if isPlayer(players.uid) == true then
                                    playersRoom = playersRoom + 1
                                    table.insert(player, players.uid)
                                end
                            end
                        end
                    end
                end

                if playersRoom < item_uid.bossMinPlayers then
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, you don't have enough players to enter. A minimum number of players is required to access this area. "..item_uid.bossMinPlayers.." players")
                     return true
                   end

                if playersRoom >= item_uid.bossMinPlayers then
                    for _, pid in ipairs(player) do
                        doTeleportThing(pid, item_uid.playersNewPos, false)
                        doSendMagicEffect(item_uid.playersNewPos, 10)
                        for i = 1, #iToCheck do
                            doPlayerRemoveItem(pid, iToCheck[i][1], iToCheck[i][2])
                        end
                        doPlayerSetStorageValue(pid, item_uid.timeStorage, math.floor(os.time() + item_uid.time))
                        doPlayerSetStorageValue(pid, item_uid.cooldown_storage, math.floor(os.time() + item_uid.time))
                        doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, item_uid.message)
                        addEvent(function()
                            addEvent(function()
                                if isPlayer(pid) and isInPosBS(getCreaturePosition(pid), item_uid.bossRoomFromPos, item_uid.bossRoomToPos) then
                                    doTeleportThing(pid, item_uid.kickPos, false)
                                    doSendMagicEffect(item_uid.kickPos, 10)
                                    doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "Your time is over in the boss room.")
                                else
                                    pid = nil
                                end
                            end, item_uid.fightTimeWarning)
                            if isPlayer(pid) and isInPosBS(getCreaturePosition(pid), item_uid.bossRoomFromPos, item_uid.bossRoomToPos) then
                                doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "You have only 5 minutes left in the boss room.")
                            else
                                pid = nil
                            end
                        end, item_uid.fightTime)
                    end
                end
                doSummonCreature(item_uid.bossName, item_uid.bossPos) 
                doTransformItem(item.uid, 1946)
            elseif item.itemid == 1946 then
                local bossRoom = 0
                for x = bossFromPos.x, bossToPos.x do
                    for y = bossFromPos.y, bossToPos.y do
                        for z = bossFromPos.z, bossToPos.z do
                            local bossPos = {x = x, y = y, z = z, stackpos = 253}
                            local bossesCheck = getThingfromPos(bossPos)
                            if bossesCheck.itemid > 0 then
                                if isPlayer(bossesCheck.uid) == true then
                                    bossRoom = bossRoom + 1
                                end
                            end
                        end
                    end
                end
                if bossRoom >= 1 then
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Someone is inside the boss room.")
                elseif bossRoom == 0 then
                    for x = bossFromPos.x, bossToPos.x do
                        for y = bossFromPos.y, bossToPos.y do
                            for z = bossFromPos.z, bossToPos.z do
                                local bossPos = {x = x, y = y, z = z, stackpos = 253}
                                local bossesCheck = getThingfromPos(bossPos)
                                if bossesCheck.itemid > 0 then
                                    doRemoveCreature(bossesCheck.uid)
                                end
                            end
                        end
                    end
                    bossRoom = 0
                    doTransformItem(item.uid, 1945)
                end
            end
        end
    end
    return true
end
