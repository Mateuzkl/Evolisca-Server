local config = {
	creationTime = 7 * 86400,
	checkTime = 7 * 86400,
	viceCount = 4,
	memberCount = 10
}

function onStartup()
	doSetStorage(13752, 0) -- bosses event
	doSetStorage(13753, 0) -- bosses event
	doSetStorage(13740, 0) -- bigfoot event
	doPrepareBombEvent()
	local data, time, result = {}, os.time(), db.getResult("SELECT `id`, `ownerid`, `creationdata`, `checkdata` FROM `guilds` WHERE `world_id` = " .. getConfigValue('worldId') .. ";")
	if(result:getID() ~= -1) then
		repeat
			data[result:getDataInt("id")] = {result:getDataInt("ownerid"), result:getDataInt("creationdata"), result:getDataInt("checkdata")}
		until not(result:next())
		result:free()
	end

	for id, v in ipairs(data) do
		local owner, created, check = v[1], v[2], v[3]
		if(created < (time - config.creationTime)) then
			result = db.getResult("SELECT `id`, `level` FROM `guild_ranks` WHERE `guild_id` = " .. id .. ";")
			if(result:getID() ~= -1) then
				local rank, ranks = 0, {}
				repeat
					ranks[result:getDataInt("id")] = result:getDataInt("level")
					if(result:getDataInt("level") == 1) then
						rank = result:getDataInt("id")
					end
				until not(result:next())
				result:free()

				local members = {0, 0, 0, 0}
				for k, v in ipairs(ranks) do
					result = db.getResult("SELECT COUNT(`id`) AS `count` FROM `players` WHERE `rank_id` = " .. k .. ";")
					if(result:getID() ~= -1) then
						members[v] = members[v] + result:getDataInt("count")
						result:free()
					end

					if(v == 2) then
						result = db.getResult("SELECT `p`.`id` FROM `players` p LEFT JOIN `accounts` a ON `p`.`account_id` = `a`.`id` WHERE `p`.`rank_id` = " .. k .. " AND (`a`.`premdays` = 0 OR (`a`.`lastday` + (`a`.`premdays` * 86400) <= 0));")
						if(result:getID() ~= -1) then
							local demote = ""
							repeat
								demote = demote .. result:getDataInt("id") .. ","
								members[2] = members[2] - 1
								members[1] = members[1] + 1
							until not(result:next())
							result:free()

							if(demote ~= "" and rank ~= 0) then
								db.executeQuery("UPDATE `players` SET `rank_id` = " .. rank .. " WHERE `id` IN (" .. demote:sub(1, -2) .. ");")
							end
						end
					end
				end

				for i = 1, 3 do
					members[4] = members[4] + members[i]
				end

				if(members[2] < config.viceCount or members[4] < config.memberCount) then
					if(check == 0) then
						db.executeQuery("UPDATE `guilds` SET `checkdata` = " .. (time + config.checkTime) .. " WHERE `id` = " .. id .. ";")
					elseif(check < time) then
						local tmp = ""
						for rank, _ in ipairs(ranks) do
							tmp = tmp .. rank .. ","
						end

						db.executeQuery("UPDATE `players` SET `rank_id` = 0, `guildnick` = '', `guildjoin` = 0 WHERE `rank_id` IN (" .. tmp:sub(1, -2) .. ");")
						db.executeQuery("DELETE FROM `guilds` WHERE `id` = " .. id .. ";")
					end
				end
			end
		end
	end

-- update daily tasks
	db.executeQuery("DELETE FROM `player_storage` WHERE `key` = " .. db.escapeString(tostring(DailyTasksLib.tasksStorage)) .. ";")
	
	db.executeQuery("UPDATE `players` SET `online` = 0 WHERE `world_id` = " .. getConfigValue('worldId') .. " AND `online` > 0;")
	db.executeQuery("UPDATE `bans` SET `active` = 0 WHERE `expires` <= " .. time .. " AND `expires` >= 0 AND `active` = 1")
	db.executeQuery("DELETE FROM `guild_wars` WHERE `status` = 0 AND `begin` < " .. (time - 2 * 86400) .. ";")
	--db.executeQuery("UPDATE `players` SET `broadcasting` = 0")

	if(getConfigValue("sqlType") ~= "sqlite") then
		db.executeQuery("TRUNCATE TABLE `player_statements`;")
	else
		db.executeQuery("DELETE FROM `player_statements`;")
	end
doSetStorage(LMS_STATUS, 0)
doSetStorage(LMS_PLAYERS_NUMBER, LMS_DEFAULT_NUMBER_OF_PLAYERS)
doCreateNpc('royal_man_npc', {x =2683, y =920, z =7}, false, true)

local config = {
     monstername = "Ashee",
     tpPositions = {
       {x = 2475, y = 1132, z = 9},
       {x = 2520, y = 996, z = 8},
       {x = 131, y = 1253, z = 4},
       {x = 166, y = 1201, z = 6},
       {x = 2528, y = 497, z = 7},
       {x = 2567, y = 389, z = 8}
     }
}
local pos = config.tpPositions[math.random(#config.tpPositions)]
doSummonCreature('Ashee', pos)

local config_hibernal = {
     monstername = "Hibernal Moth",
     tpPositions = {
       {x = 1368, y = 2630, z = 7},
       {x = 1688, y = 2652, z = 6},
       {x = 1589, y = 2807, z = 7},
       {x = 1824, y = 2952, z = 7},
       {x = 1516, y = 2905, z = 7}
     }
}
local pos = config_hibernal.tpPositions[math.random(#config_hibernal.tpPositions)]
doSummonCreature('Hibernal Moth', pos)

local configmount = {
     mountname = "Cinnamon Ibex",
     mountPositions = {
       {x = 201, y = 1214, z = 3},
       {x = 243, y = 1180, z = 7},
       {x = 186, y = 1263, z = 6},
       {x = 110, y = 1263, z = 3},
       {x = 238, y = 1214, z = 3},
       {x = 229, y = 1125, z = 7}
     }
}
local mountpos = configmount.mountPositions[math.random(#configmount.mountPositions)]
doSummonCreature('Cinnamon Ibex', mountpos)


local configdromedary = {
     mountname = "Dromedary",
     dromedaryPositions = {
       {x = 1579, y = 548, z = 7}, -- in Behemoth 
       {x = 1614, y = 1134, z = 7}, -- in Tortoise 
       {x = 1909, y = 1171, z = 7}, -- in Hellspawn 
       {x = 1975, y = 1359, z = 12}, -- in mystic ember ring quest
       {x = 1101, y = 848, z = 7}  -- in Serpent Spawn
     }
}
local dromedarypos = configdromedary.dromedaryPositions[math.random(#configdromedary.dromedaryPositions)]
doSummonCreature('Dromedary', dromedarypos)

doLoadCheckpoints()
doSetStorage(10002, 0) --rook areana
doSetStorage(GlobalStorageKeys.boss_raid_parchment, 0) -- boss raid room
doSetStorage(GlobalStorageKeys.world_exp_storage, 0) 
doSetStorage(GlobalStorageKeys.world_loot_storage, 0) 
doSetStorage(GlobalStorageKeys.skulled_monster_time, 0) 
doSetStorage(GlobalStorageKeys.box_monster_time, 0) 
doSetStorage(GlobalStorageKeys.orb_monster_time, 0) 
doSetStorage(GlobalStorageKeys.world_task_storage, 0)
doSetStorage(GlobalStorageKeys.endgame_amulet_item_storage, 0)
doSetStorage(GlobalStorageKeys.endgame_amulet_light_storage, 0)
doSetStorage(GlobalStorageKeys.boss_parchment_time_storage, 0)
doSetStorage(GlobalStorageKeys.world_exp_parchment_storage, 0)
doSetStorage(GlobalStorageKeys.quest_weapon_1800_summone, 0)
addEvent(doSaveServer, 1000)
	-- clear inactive houses
	local inactive_houses_config = {
		days = 10,
		log = true,
		file = getDataDir() .. "/logs/cleanhouses.txt",
		onlyNonPremium = false
	}

	local ns_query =[[ SELECT houses.owner, houses.id as hid, houses.name as house_name ,players.name FROM houses
            LEFT JOIN players ON players.id=houses.owner
            LEFT JOIN accounts ON players.account_id=accounts.id
            WHERE players.lastlogin < (UNIX_TIMESTAMP() - ]] ..inactive_houses_config.days.. [[*24*60*60)
            ]] ..(inactive_houses_config.onlyNonPremium and ' AND accounts.premdays=0 ' or '')..[[
            AND	players.world_id =]] .. getConfigValue("worldId")
    local house = db.getResult(ns_query)
    local logs = " :: Houses cleaned:\n\n"
    if house:getID() ~= -1 then
    	repeat   
    		logs = logs .. house:getDataString('house_name') ..", owned by " .. house:getDataString('name') .. "\n"
    		setHouseOwner(house:getDataInt('hid'), 0)
    	until not house:next()
    	house:free()
    else
    	logs = logs .. "There were no houses to clean."
    end
    if inactive_houses_config.log then
    	doWriteLogFile(inactive_houses_config.file, logs)
    end 
    
	local noraml_bosses_config = {
  		{
  			boss = "infectanus",
  			storage = GlobalStorageKeys.infectanus
  		},
  		{
  			boss = "ward barbarian",
  			storage = GlobalStorageKeys.ward_barbarian
  		},
  		{
  			boss = "death mage",
  			storage = GlobalStorageKeys.death_mage_boss2
  		},
  		{
  			boss = "ethershreck",
  			storage = GlobalStorageKeys.ethershreck
  		},
  		{
  			boss = "dracola",
  			storage = GlobalStorageKeys.dracola
  		},
  		{
  			boss = "ancient fungus",
  			storage = GlobalStorageKeys.ancient_fungus
  		},
  		{
  			boss = "lizard high guard",
  			storage = GlobalStorageKeys.lizard_high_guard_boss
  		},
  		{
  			boss = "metal freak",
  			storage = GlobalStorageKeys.metal_freak
  		},
  		{
  			boss = "abyssador",
  			storage = GlobalStorageKeys.abyssador
  		},
  		{
  			boss = "mortal illusion",
  			storage = GlobalStorageKeys.mortal_illusion
  		},
  		{
  			boss = "shadowgeist",
  			storage = GlobalStorageKeys.shadowgeist
  		},
  		{
  			boss = "phantom shade",
  			storage = GlobalStorageKeys.phantom_shade
  		},
  		{
  			boss = "actors power",
  			storage = GlobalStorageKeys.actors_power
  		},
  		{
  			boss = "ashee",
  			storage = GlobalStorageKeys.ashee_boss
  		},
  		{
  			boss = "cinnamon ibex",
  			storage = GlobalStorageKeys.cinnamon_ibex_boss
  		},
  		{
  			boss = "dromedary",
  			storage = GlobalStorageKeys.dromedary_mount
  		},
  		{
  			boss = "hibernal moth",
  			storage = GlobalStorageKeys.hibernal_moth_boss
  		}
  	}

  	for i = 1, #noraml_bosses_config do
  		doSetStorage(noraml_bosses_config[i].storage, 0)
  	end

  	local hourly_bosses_config = {
  		{
  			boss = "glooth bomb",
  			pos = {x = 145, y = 531, z = 13},
  			storage = GlobalStorageKeys.glooth_bomb
  		},
  		{
  			boss = "eldritchbane",
  			pos = {x = 2145, y = 476, z = 7},
  			storage = GlobalStorageKeys.eldritchbane_boss
  		},
  		{
  			boss = "frostbite",
  			pos = {x = 2191, y = 555, z = 8},
  			storage = GlobalStorageKeys.frostbite_boss
  		},
  		{
  			boss = "ise",
  			pos = {x = 2363, y = 289, z = 7},
  			storage = GlobalStorageKeys.ise_boss
  		},
  		{
  			boss = "blackbeard the ruthless",
  			pos = {x = 228, y = 1136, z = 7},
  			storage = GlobalStorageKeys.pirate_hourly_boss
  		},
  		{
  			boss = "tyrn",
  			pos = {x = 291, y = 1215, z = 7},
  			storage = GlobalStorageKeys.tyrn_boss
  		},
  		{
  			boss = "senkken",
  			pos = {x = 2499, y = 291, z = 7},
  			storage = GlobalStorageKeys.senkken_boss
  		},
  		{
  			boss = "demon visco",
  			pos = {x = 2376, y = 46, z = 7},
  			storage = GlobalStorageKeys.demon_visco_boss
  		},
  		{
  			boss = "cerberus",
  			pos = {x = 2691, y = 1226, z = 13},
  			storage = GlobalStorageKeys.cerberus_boss
  		},
  		{
  			boss = "shenlong lord",
  			pos = {x = 2607, y = 451, z = 15},
  			storage = GlobalStorageKeys.shenlong_lord_boss
  		},
  		{
  			boss = "savage king",
  			pos = {x = 1551, y = 3047, z = 7},
  			storage = GlobalStorageKeys.savage_king_boss
  		},
  		{
  			boss = "gorillion",
  			pos = {x = 2581, y = 1097, z = 15},
  			storage = GlobalStorageKeys.gorillion_boss
  		},
  		{
  			boss = "arcanum",
  			pos = {x = 2083, y = 1220, z = 15},
  			storage = GlobalStorageKeys.arcanum_boss
  		},
  		{
  			boss = "sorcelight",
  			pos = {x = 2678, y = 1375, z = 15},
  			storage = GlobalStorageKeys.sorcelight_boss
  		},
  		{
  		boss = "grimreaper",
  			pos = {x = 2251, y = 1634, z = 15},
  			storage = GlobalStorageKeys.grimreaper_boss
  		},
  		{
  			boss = "nyx",
  			pos = {x = 5832, y = 3216, z = 9},
  			storage = GlobalStorageKeys.nyx_boss
  		},
  		{
  			boss = "chillax",
  			pos = {x = 1723, y = 3122, z = 7},
  			storage = GlobalStorageKeys.chillax_boss
  		},
  		{
  			boss = "snowdrake",
  			pos = {x = 2078, y = 3122, z = 5},
  			storage = GlobalStorageKeys.snowdrake_boss
  		},
  		{
  			boss = "ebon tidecaller",
  			pos = {x = 5932, y = 3284, z = 7},
  			storage = GlobalStorageKeys.ebon_tidecaller_boss
  		}
  	}

  	for i = 1, #hourly_bosses_config do
  		doCreateMonster(hourly_bosses_config[i].boss, hourly_bosses_config[i].pos, false, true)
  		doSetStorage(hourly_bosses_config[i].storage, 0)
  	end
  		loadMarket()
	return true
end

function onGlobalSave()
	if(getGameState() ~= GAMESTATE_CLOSING) then
		return onStartup()
	end

	return true
end
