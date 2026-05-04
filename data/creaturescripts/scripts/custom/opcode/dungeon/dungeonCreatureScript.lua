dofile(getDataDir() .. 'lib/dungeonLib.lua')
local players = {}
local players1 = {}

local function isPathableDungeon(pos)
    if getTileThingByPos(pos).itemid ~= 0 then
        local tile = getThingfromPos(pos).uid    
        if hasProperty(tile, CONST_PROP_BLOCKSOLID) or hasProperty(tile, CONST_PROP_BLOCKPATHFIND) or hasProperty(tile, CONST_PROP_BLOCKINGANDNOTMOVABLE) then
            return false
        end
        return true
    end
    return false
end

local water_tiles = {4614, 4615, 4616, 4617, 4618, 4619, 4620, 4621, 4622, 4623, 4624, 4625, 4665, 4666, 4820, 4821, 4822, 4823, 4824, 4825}


function onExtendedOpcode(cid, opcode, buffer)
  if opcode ~= 70 then
	return true
  end
    local json_status, json_data =
    pcall(
      function()
        return json.decode(buffer)
    end
    )
    if not json_status then
      print("SHOP json error: " .. json_data)
      return false
  end

  local action = json_data["action"]
  local data = json_data["data"]
  if not action or not data then
      return false
  end

if action == "getDungeonInfo" then
    local dungeonName = data 
    local dungeonInfo = getDungeonInfo(dungeonName)
    
--[[if dungeonInfo then
    print("Dungeon Info:")
    for key, value in pairs(dungeonInfo) do
        print(key .. ": " .. tostring(value))
    end
else
    print("Dungeon not found.")
end]]--

doSendPlayerExtendedOpcode(cid, 70, dungeonInfo)
end

if action == "startDungeon" then
        local party = getPlayerParty(cid)
    if(exhaustion.check(cid, PlayerStorageKeys.module_exhausted)) then
                    return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                end
			if not party then
				exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)
			end
  local from = {x = 842, y = 955, z = 7}
  local to = {x = 849, y = 960, z = 7}
  if isPlayer(cid) then
      local item_uid = configDungeons[data]
      if item_uid then
        local room = findFreeRoom(item_uid)
        if not room then
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, this dungeon is busy, you need to wait or pick another one.")
            return true
        end 

        local members = {cid}
        local totalPlayers = 0
        local averageLevel = 0
        if(party) then
            members = getPartyMembers(party)
            if(#members > 4) then
                return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Too many players, maximum is 4 allowed in my dungeon!")
            end
        end

        for _, pid in ipairs(members) do
            exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)
            totalPlayers = totalPlayers + 1
            averageLevel = averageLevel + getPlayerLevel(pid)
            if getPlayerLevel(pid) < item_uid.level_to_eneter or getPlayerLevel(pid) > item_uid.max_level_to_eneter then
                return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Apologies, but "..getCreatureName(pid).." doesn't have permission to enter this dungeon due to their level.")

            elseif isGoldenAccount(pid) and getPlayerStorageValue(pid, configDungeons.dungeons_Today) >= 4 then
                doSendMagicEffect(getPlayerPosition(pid), 2)
                return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Sorry, but "..getCreatureName(pid).." has already completed their dungeon for today.")

            elseif getPlayerStorageValue(pid, configDungeons.dungeons_Today) >= 3 and (not isGoldenAccount(pid)) then
                doSendMagicEffect(getPlayerPosition(pid), 2)
                return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Sorry, but "..getCreatureName(pid).." has already completed their dungeon for today.")

            elseif not isInRange(getThingPosition(pid), from, to) then
              return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Apologies, but All your party members need to stay closer.")
              
          --elseif getPlayerStorageValue(pid, item_uid.storage_checker) > os.time() then
            --return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Apologies, "..getCreatureName(pid).." have to wait some minutes to can enter again.")
        end
			doPlayerSetStorageValue(pid, PlayerStorageKeys.dset_id, item_uid.level_to_eneter)
			doPlayerSetStorageValue(pid, PlayerStorageKeys.droom_id, room.dung_from_pos.z)
    end

   -- local crts = getCreaturesInDungeon(room.dung_from_pos, room.dung_to_pos)
    -- if (#crts > 0) then
        -- for i = 1, #crts do
            -- doRemoveCreature(crts[i])
        -- end
    -- end
	deleteMonstersSummonedForceDung(item_uid.level_to_eneter, room.dung_from_pos.z)
	doPlayerSetStorageValue(cid, PlayerStorageKeys.dset_id, item_uid.level_to_eneter)
	doPlayerSetStorageValue(cid, PlayerStorageKeys.droom_id, room.dung_from_pos.z)
    averageLevel = averageLevel / totalPlayers
    local index = totalPlayers * (math.random(11,13) / 10)
    local monster_amount = math.floor(item_uid.how_many_mobs_for_one_player * index)
    local amount = math.floor(item_uid.how_many_mobs_for_one_player * index) + 150
	if item_uid.level_to_eneter == 3500 then
		amount = math.floor(amount * 1.65)
	elseif item_uid.level_to_eneter == 3000 then
		amount = math.floor(amount * 1.4)
		monster_amount = monster_amount * 0.75
	end
	if amount > 900 and item_uid.level_to_eneter == 3000 then
		amount = 900
	end
    local monster = nil
    local pos = {x = 0, y = 0, z = 0, stackpos = 0}
    local continue = false
	local pass = false
	local y = 0
    for i = 1, amount do
        while continue == false do
            pos.x = math.random(room.dung_from_pos.x, room.dung_to_pos.x)
            pos.y = math.random(room.dung_from_pos.y, room.dung_to_pos.y)
            pos.z = math.random(room.dung_from_pos.z, room.dung_to_pos.z)
            if not isInArray(water_tiles, getTileThingByPos(pos).itemid) then
			   if isPathableDungeon(pos) or y > 10000 then
                    continue = true
                end
            end
			y = y + 1
		end
        continue = false
        monster = doCreateDungeonMonster(item_uid.monster_name[math.random(1,3)], pos, averageLevel)
		insertSummonedMonster_DUNG(item_uid.level_to_eneter, room.dung_from_pos.z, monster)
    end

    local boss = false
    if(math.random(1,100) <= item_uid.chance_to_creat_boss) then 
        monster = doCreateDungeonMonster(item_uid.boss_name, pos, averageLevel)
		insertSummonedMonster_DUNG(item_uid.level_to_eneter, room.dung_from_pos.z, monster)
        boss = true
    end
    for _, pid in ipairs(members) do
      doSendMagicEffect(getPlayerPosition(pid), 2)
      doTeleportThing(pid, room.newplayerpos, false)
      doPlayerSetStorageValue(pid, configDungeons.kill_counter, 0)
      doPlayerSetStorageValue(pid, item_uid.storage_checker, math.floor(os.time() + item_uid.time_to_make_again))
      doPlayerSetStorageValue(pid, configDungeons.time_in_dungeon, math.floor(os.time() + item_uid.time_in_dung))
      if (boss) then
      doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "To earn a reward, you must eliminate a total of "..monster_amount.." creatures within a 30-minute time frame, the boss is a live you can use exiva "..item_uid.boss_name.." .")
      else
        doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "To earn a reward, you must eliminate a total of "..monster_amount.." creatures within a 30-minute time frame.")
    end
      doCreatureSetStorage(pid, configDungeons.indungeon, 1)
      doCreatureSetStorage(pid,PlayerStorageKeys.player_run_dungeon,item_uid.player_run_dungeon)
      doCreatureSetStorage(pid, configDungeons.number_of_kills, monster_amount)
      local tmp = (getCreatureStorage(pid, configDungeons.dungeons_Today) + 1)
      doCreatureSetStorage(pid, configDungeons.dungeons_Today, tmp)
      doPlayerSendTextMessage(pid, MESSAGE_INFO_DESCR, "You are entering the dungeon. It is your "..((tmp == 1) and "first" or ((tmp == 2) and "second" or ((tmp == 3) and "third" or (tmp.."th")))).." dungeon today,to know the time left use !dungtime.")
      doPlayerSendTextMessage(pid, MESSAGE_STATUS_CONSOLE_ORANGE, "to leave dungeon you have to relog in protection zone.")
      doSendMagicEffect(room.newplayerpos, 10)
      doPlayerOpenChannel(pid,15)
      local test = {
   name = "dungeon",
   duration = 1800000
}
doSendPlayerExtendedOpcode(pid,136, json.encode({action = "start", data = test}))
	  if players[getPlayerGUID(pid)] then
		stopEvent(players[getPlayerGUID(pid)])
        players[getPlayerGUID(pid)] = nil
	  end
	  if players1[getPlayerGUID(pid)] then
		stopEvent(players1[getPlayerGUID(pid)])
		players1[getPlayerGUID(pid)] = nil
	  end
	  local guid = getPlayerGUID(pid)
      players[guid] = addEvent(function(guid)
        players1[guid] = addEvent(function(guid)
            if isPlayer(pid) and isInPos(getCreaturePosition(pid), room.dung_from_pos, room.dung_to_pos) then
				deleteMonstersSummoned_DUNG(item_uid.level_to_eneter, room.dung_from_pos.z)
				doCreatureSetStorage(pid, PlayerStorageKeys.dset_id, 0)
				doCreatureSetStorage(pid, PlayerStorageKeys.droom_id, 0)
                doTeleportThing(pid, item_uid.kick_pos, false)
                doSendMagicEffect(getPlayerPosition(pid), 2)
                doCreatureSetStorage(pid, configDungeons.indungeon, 0)
                doCreatureSetStorage(pid, PlayerStorageKeys.player_run_dungeon, 0)
                local test = {
   name = "dungeon",
   duration = 0
}
doSendPlayerExtendedOpcode(pid,136, json.encode({action = "start", data = test}))
				players1[guid] = nil
            else
				players1[guid] = nil
            end
        end, item_uid.dung_time_warning, guid)
        if isPlayer(pid) and isInPos(getCreaturePosition(pid), room.dung_from_pos, room.dung_to_pos) then
            doPlayerSendTextMessage(pid, MESSAGE_STATUS_CONSOLE_ORANGE, "Hurry up! You have 5 minutes left, and you will be kicked out.")
				players[guid] = nil
        else
            	players[guid] = nil
        end
    end, item_uid.dung_time, guid)
  end
end
end
return true
end
return true
end

