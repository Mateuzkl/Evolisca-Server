local config = {
    -- dungeon normal
    [63401] = {
        rooms = {
            {
                newplayerpos = {x = 911, y = 1098, z = 0}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 0},
                daily_from_pos = {x = 829, y = 1077, z = 0},
                daily_to_pos = {x = 927, y = 1187, z = 0}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 1}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 1},
                daily_from_pos = {x = 829, y = 1077, z = 1},
                daily_to_pos = {x = 927, y = 1187, z = 1}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 2}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 2},
                daily_from_pos = {x = 829, y = 1077, z = 2},
                daily_to_pos = {x = 927, y = 1187, z = 2}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 3}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 3},
                daily_from_pos = {x = 829, y = 1077, z = 3},
                daily_to_pos = {x = 927, y = 1187, z = 3}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 4}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 4},
                daily_from_pos = {x = 829, y = 1077, z = 4},
                daily_to_pos = {x = 927, y = 1187, z = 4}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 5}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 5},
                daily_from_pos = {x = 829, y = 1077, z = 5},
                daily_to_pos = {x = 927, y = 1187, z = 5}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 6}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 6},
                daily_from_pos = {x = 829, y = 1077, z = 6},
                daily_to_pos = {x = 927, y = 1187, z = 6}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 7}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 7},
                daily_from_pos = {x = 829, y = 1077, z = 7},
                daily_to_pos = {x = 927, y = 1187, z = 7}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 8}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 8},
                daily_from_pos = {x = 829, y = 1077, z = 8},
                daily_to_pos = {x = 927, y = 1187, z = 8}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 9}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 9},
                daily_from_pos = {x = 829, y = 1077, z = 9},
                daily_to_pos = {x = 927, y = 1187, z = 9}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 10}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 10},
                daily_from_pos = {x = 829, y = 1077, z = 10},
                daily_to_pos = {x = 927, y = 1187, z = 10}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 11}, -- dungeon start pos
                daily_boss = {x = 895, y = 1131, z = 11},
                daily_from_pos = {x = 829, y = 1077, z = 11},
                daily_to_pos = {x = 927, y = 1187, z = 11}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 12}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 12},
                daily_from_pos = {x = 829, y = 1077, z = 12},
                daily_to_pos = {x = 927, y = 1187, z = 12}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 13}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 13},
                daily_from_pos = {x = 829, y = 1077, z = 13},
                daily_to_pos = {x = 927, y = 1187, z = 13}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 14}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 14},
                daily_from_pos = {x = 829, y = 1077, z = 14},
                daily_to_pos = {x = 927, y = 1187, z = 14}
            },
            {
                newplayerpos = {x = 911, y = 1098, z = 15}, -- dungeon start pos 
                daily_boss = {x = 895, y = 1131, z = 15},
                daily_from_pos = {x = 829, y = 1077, z = 15},
                daily_to_pos = {x = 927, y = 1187, z = 15}
            }

        },
        daily_time = 25 * 60 * 1000, -- 25 mins then 5 mins after warning
        daily_time_warning = 5 * 60 * 1000, -- 5 mins before the end
        time_in_daily = 30 * 60,
        boss_name = "Ancient Scarab",
        monster_name = {"tunnel tyrant", "cave devourer", "high voltage elemental"},
        how_many_mobs_for_one_player = 100,
        storage_checker = PlayerStorageKeys.daily_reward_again,
        time_to_make_again = 20 * 60 * 60   -- 20 hours
    },
    kick_pos = {x = 1000, y = 1000, z = 7},
    player_in_daily = PlayerStorageKeys.in_daily_reward,
    level_to_eneter = 200
}

function formatTime(seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local remainingSeconds = seconds % 60

    local timeString = ""
    if hours > 0 then
        timeString = timeString .. hours .. " hours, "
    end
    if minutes > 0 then
        timeString = timeString .. minutes .. " minutes, "
    end
    timeString = timeString .. remainingSeconds .. " seconds"

    return timeString
end

function getRemainingTimeUntilMidnight()
    local currentTime = os.time()
    local midnight = os.date("*t", os.time{year=os.date("%Y"), month=os.date("%m"), day=os.date("%d")+1, hour=0, min=0, sec=0})
    local midnightTime = os.time(midnight)
    local remainingTime = midnightTime - currentTime

    return remainingTime
end


local function findFreeRoomDD(settings)
    for _, room in pairs(settings.rooms) do
        if not isPlayerInArea(room.daily_from_pos, room.daily_to_pos) then
            return room
        end
    end

    return false
end

local function isInPosDD(playerPos, fromPos, toPos)
    if playerPos.x >= fromPos.x and playerPos.x <= toPos.x then
        if playerPos.y >= fromPos.y and playerPos.y <= toPos.y then
            if playerPos.z >= fromPos.z and playerPos.z <= toPos.z then
                return true
            end
        end
    end

    return false
end
local water_tiles = {4614, 4615, 4616, 4617, 4618, 4619, 4620, 4621, 4622, 4623, 4624, 4625, 4665, 4666, 4820, 4821, 4822, 4823, 4824, 4825}

  -- local function getCreaturesInDailyRooms(fromPos, toPos)
    -- local creaturesInArena = {}
	-- local index = 1
    -- for x = fromPos.x, toPos.x do
        -- for y = fromPos.y, toPos.y do
                -- local creature = getTopCreature({x = x, y = y, z = fromPos.z}).uid
                -- if creature and isMonster(creature) then
                    -- creaturesInArena[index]= creature
					-- index = index + 1
                -- end
            -- end
    -- end
    
    -- return creaturesInArena
-- end

local function deleteCreaturesInMyRoom(cid)

return true
end
local function isPathable(pos)
    if getTileThingByPos(pos).itemid ~= 0 then
        local tile = getThingfromPos(pos).uid    
        if hasProperty(tile, CONST_PROP_BLOCKSOLID) or hasProperty(tile, CONST_PROP_BLOCKPATHFIND) or hasProperty(tile, CONST_PROP_BLOCKINGANDNOTMOVABLE) then
            return false
        end
        return true
    end
    return false
end

local test = false
function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= 1002 then
        return false
    end  
    if(exhaustion.check(cid, PlayerStorageKeys.module_exhausted)) then
                    return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                end

exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)

    local pos = {x = 997, y = 996, z = 7}
    local uids = 63401
    if isPlayer(cid) then
        if buttonId == 1 then
    local pos = getThingPosition(cid)
    local tile_info = getTileInfo(pos)
    if not(tile_info.protection) then
        return true
    end
            doTeleportThing(cid, {x = 1000, y = 1000, z = 7})
        end
        local item_uid = config[uids]
           if buttonId == 2 then
            local pos = getThingPosition(cid)
    local tile_info = getTileInfo(pos)
    if not(tile_info.protection) then
        return true
    end
            local room = findFreeRoomDD(item_uid)
            local player = {0, 0, 0, 0}
            if not room then
                doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "All Rooms is busy, please try again later.")
                return true
            end 

                if getPlayerLevel(cid) < config.level_to_eneter then
                    return true, doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false), doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Apologize, but you haven't reached the required level to begin your daily mission. The level requirement is {200}.")
                    end

                if getPlayerStorageValue(cid, item_uid.storage_checker) > os.time() then
                    doSendMagicEffect(getPlayerPosition(cid), 2)
                    local check_storage = getPlayerStorageValue(cid, item_uid.storage_checker)
                    local check_storage_timer = math.max(check_storage - os.time(), 0)
                    local hours = math.floor(check_storage_timer / (60 * 60))
                    check_storage_timer = check_storage_timer - hours * 60 * 60
                    local minutes = math.floor(check_storage_timer / 60)
                    check_storage_timer = check_storage_timer - minutes * 60
                    local seconds = check_storage_timer
                  --  local remainingTime = getRemainingTimeUntilMidnight()
                    --local formattedTime = formatTime(remainingTime)
                    local time_msg = string.format("%d hour(s), %d minute(s), %d second(s)", hours, minutes, seconds)
                    return true, doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false), doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Sorry, you have to wait "..time_msg.." to enter again.")
              end

   -- local crts = getCreaturesInDailyRooms(room.daily_from_pos, room.daily_to_pos)
    -- if (#crts > 0) then
        -- for i = 1, #crts do
            -- doRemoveCreature(crts[i])
        -- end
    -- end
	doPlayerSetStorageValue(cid, PlayerStorageKeys.room_id, room.daily_from_pos.z)
    local amount = item_uid.how_many_mobs_for_one_player
    local pos = {x = 0, y = 0, z = 0, stackpos = 0}
    local continue = false
	local monster = nil
    for i = 1, amount do
		local y = 1
        continue = false
        while continue == false and y < 1000 do
			y = y + 1
            pos.x = math.random(room.daily_from_pos.x, room.daily_to_pos.x)
            pos.y = math.random(room.daily_from_pos.y, room.daily_to_pos.y)
            pos.z = math.random(room.daily_from_pos.z, room.daily_to_pos.z)
            if not isInArray(water_tiles, getTileThingByPos(pos).itemid) then
                if isPathable(pos) then
                    continue = true
                end
            end
        end
		monster = doCreateDungeonMonster(item_uid.monster_name[math.random(1,3)], pos, getPlayerLevel(cid))
		insertSummonedMonster_Daily(room.daily_from_pos.z, monster)
    end


             monster = doCreateDungeonMonster(item_uid.boss_name, room.daily_boss, getPlayerLevel(cid))
			insertSummonedMonster_Daily(room.daily_from_pos.z, monster)
              doSendMagicEffect(getPlayerPosition(cid), 2)
              doTeleportThing(cid, room.newplayerpos, false)
              doPlayerSetStorageValue(cid, item_uid.storage_checker, math.floor(os.time() + item_uid.time_to_make_again))
              doPlayerSetStorageValue(cid, config.player_in_daily, 1)
              doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have only 30 minutes to kill all creatures to get a reward from the bos at the end.")
               doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "to leave daily quest you have to relog in protection zone.")
              doSendMagicEffect(room.newplayerpos, 10)
              local test = {
   name = "daily reward",
   duration = 1800000
}
doSendPlayerExtendedOpcode(cid,136, json.encode({action = "start", data = test}))
              addEvent(function()
                addEvent(function()
                    if isPlayer(cid) and isInPosDD(getCreaturePosition(cid), room.daily_from_pos, room.daily_to_pos) then
                        doTeleportThing(cid, config.kick_pos, false)
                        doSendMagicEffect(getPlayerPosition(cid), 2)
                        doPlayerSetStorageValue(cid, config.player_in_daily, 0)
							deleteMonstersSummoned_Daily(room.daily_from_pos.z)
                            local test = {
   name = "daily reward",
   duration = 0
}
doSendPlayerExtendedOpcode(cid,136, json.encode({action = "start", data = test}))
                    else
                        cid = nil
                    end
                end, item_uid.daily_time_warning)
                if isPlayer(cid) and isInPosDD(getCreaturePosition(cid), room.daily_from_pos, room.daily_to_pos) then
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have only 5 minutes left.")
                else
                    cid = nil
                end
            end, item_uid.daily_time)
          end
  end
  return true
end
