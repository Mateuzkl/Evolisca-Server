local config = {
    -- dungeon level 300
    [13529] = {
        rooms = {
            {
                newplayerpos = {x = 2288, y = 2063, z = 7}, -- Spawn start pos 
                dung_from_pos = {x = 2231, y = 1881, z = 7},
                dung_to_pos = {x = 2369, y = 2075, z = 7}
            },
            {
                newplayerpos = {x = 1936, y = 2066, z = 7}, -- Spawn start pos 
                dung_from_pos = {x = 1879, y = 1884, z = 7},
                dung_to_pos = {x = 2017, y = 2078, z = 7}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 7}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 7},
                dung_to_pos = {x = 2194, y = 2075, z = 7}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 8}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 8},
                dung_to_pos = {x = 2194, y = 2075, z = 8}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 9}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 9},
                dung_to_pos = {x = 2194, y = 2075, z = 9}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 10}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 10},
                dung_to_pos = {x = 2194, y = 2075, z = 10}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 11}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 11},
                dung_to_pos = {x = 2194, y = 2075, z = 11}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 12}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 12},
                dung_to_pos = {x = 2194, y = 2075, z = 12}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 13}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 13},
                dung_to_pos = {x = 2194, y = 2075, z = 13}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 14}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 14},
                dung_to_pos = {x = 2194, y = 2075, z = 14}
            },
            {
                newplayerpos = {x = 2112, y = 2064, z = 15}, -- Spawn start pos 
                dung_from_pos = {x = 2056, y = 1881, z = 15},
                dung_to_pos = {x = 2194, y = 2075, z = 15}
            }
        },
        kick_pos = {x = 1000, y = 1000, z = 7},
        level_needed = 800,
        storage_checker = PlayerStorageKeys.spawn_parchment_1,
        check_storage_checker = PlayerStorageKeys.spawn_parchment_time_check,
        time_to_make_again = 6 * 60 * 60 ,
        time_in_spawn = 1 * 60 * 60 ,
        boss_time = 55 * 60 * 1000, -- 55 mins then 5 mins after warning
        boss_time_warning = 5 * 60 * 1000, -- 5 mins before the end
        total_boss_time = 60
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
    -- dungeon level 1800
    [3001451240] = {
        rooms = {
            {
                newplayerpos = {x = 16875, y = 16698, z = 7}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 7},
                dung_to_pos = {x = 16898, y = 16723, z = 7}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 8}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 8},
                dung_to_pos = {x = 16898, y = 16723, z = 8}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 9}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 9},
                dung_to_pos = {x = 16898, y = 16723, z = 9}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 10}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 10},
                dung_to_pos = {x = 16898, y = 16723, z = 10}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 11}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 11},
                dung_to_pos = {x = 16898, y = 16723, z = 11}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 12}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 12},
                dung_to_pos = {x = 16898, y = 16723, z = 12}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 13}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 13},
                dung_to_pos = {x = 16898, y = 16723, z = 13}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 14}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 14},
                dung_to_pos = {x = 16898, y = 16723, z = 14}
            },
            {
                newplayerpos = {x = 16875, y = 16698, z = 15}, -- dungeon start pos 
                dung_from_pos = {x = 16853, y = 16692, z = 15},
                dung_to_pos = {x = 16898, y = 16723, z = 15}
            }
        },
        kick_pos = {x = 1000, y = 1000, z = 7},
        level_needed = 1500,
        storage_checker = PlayerStorageKeys.spawn_parchment_2,
        check_storage_checker = PlayerStorageKeys.spawn_parchment_time_check,
        time_to_make_again = 6 * 60 * 60 ,
        time_in_spawn = 1 * 60 * 60 ,
        boss_time = 5 * 60 * 1000, -- 25 mins then 5 mins after warning
        boss_time_warning = 5 * 60 * 1000, -- 5 mins before the end
        total_boss_time = 10
    }
}

local function findFreeRoomSpawn(settings)
    for _, room in pairs(settings.rooms) do
        if not isPlayerInArea(room.dung_from_pos, room.dung_to_pos) then
            return room
        end
    end

    return false
end

local function isInPosSpawn(playerPos, fromPos, toPos)
    if playerPos.x >= fromPos.x and playerPos.x <= toPos.x then
        if playerPos.y >= fromPos.y and playerPos.y <= toPos.y then
            if playerPos.z >= fromPos.z and playerPos.z <= toPos.z then
                return true
            end
        end
    end

    return false
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local item_uid = config[item.id]
        if item_uid then
            local room = findFreeRoomSpawn(item_uid)
            local player = {0, 0, 0, 0}
            local pCount = 0


            if getPlayerLevel(cid) < item_uid.level_needed then
               return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have a high enough level to use this parchment. The level requirement for this parchment is "..item_uid.level_needed..".")
            end

            if getPlayerStorageValue(cid,item_uid.check_storage_checker) > os.time() then
                time = timeString(getCreatureStorage(cid, item_uid.check_storage_checker) - os.time())
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "sorry, but only one parchment can be used every 6 hours. You will be able to use another parchment in "..time..".")
                return true 
            end

            if not room then
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "All spawns are currently occupied. Please try again later.")
                return true
            end 

            doSendMagicEffect(getPlayerPosition(cid), 2)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You now own these spawns for "..item_uid.total_boss_time.." minutes. Enjoy your time and good luck with the increased experience gain.")
            doSendLightEffect(cid, CONST_ANI_ENERGY, 20, false, 3)
            local pos = getThingPosition(cid)
            addEvent(doSendMagicEffect, 400, pos, CONST_ME_POFF)            
            addEvent(valid(doTeleportThing), 500, cid, room.newplayerpos, true, true)
            addEvent(valid(doSendLightEffect), 750, cid, CONST_ANI_ENERGY, 20, true, 3)
            addEvent(doSendMagicEffect, 850, room.newplayerpos, CONST_ME_TELEPORT)
            doPlayerSetStorageValue(cid, item_uid.storage_checker, math.floor(os.time() + item_uid.time_in_spawn))
            doPlayerSetStorageValue(cid, item_uid.check_storage_checker, math.floor(os.time() + item_uid.time_to_make_again))
            doRemoveItem(item.uid,1)
            addEvent(function()
                addEvent(function()
                    if isPlayer(cid) and isInPosSpawn(getCreaturePosition(cid), room.dung_from_pos, room.dung_to_pos) then
                        doTeleportThing(cid, item_uid.kick_pos, false)
                        doSendMagicEffect(getPlayerPosition(cid), 2)
                        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Your spawn time has expired.")
                    else
                        cid = nil
                    end
                end, item_uid.boss_time_warning)
                if isPlayer(cid) and isInPosSpawn(getCreaturePosition(cid), room.dung_from_pos, room.dung_to_pos) then
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have only 5 minutes remaining in your spawn ground.")
                else
                    cid = nil
                end
            end, item_uid.boss_time)
        end
    end
    return true
end
