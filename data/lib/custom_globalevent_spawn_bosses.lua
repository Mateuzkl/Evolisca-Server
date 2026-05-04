local config = {
	{	
		time = 
		{
			"19:59"	-- time by hours to spawn
		},
		cast_message = true,	
		needed_level = true,
		level_to_enter = 2500,
		spawn_location= "the underground Unholy Ruins",
		boss_name = "Jungle Core",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=708, y=1051, z=7},	-- position where boss spawn
		chance_to_spawn = 100,	-- chance to spawn the boss %
		storage = 431042	-- storage to indicate if the boss spawned or no
	},	
--**********************************************************************************************************************
	{	
		time = 
		{	
			"15:59"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 2500,
		spawn_location= "the underground Unholy Ruins",
		boss_name = "The Guru",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=617, y=1058, z=7},	-- position where boss spawn
		chance_to_spawn = 100,	-- chance to spawn the boss %
		storage = 431043	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{	
		time = 
		{	
			"11:59"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 2500,
		spawn_location= "the underground Unholy Ruins",
		boss_name = "Xiarax",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=656, y=1059, z=7},	-- position where boss spawn
		chance_to_spawn = 100,	-- chance to spawn the boss %
		storage = 431045	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{
		time = 
		{	
			"23:59"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 2500,
		spawn_location= "the underground Unholy Ruins",
		boss_name = "Zorah",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=651, y=1132, z=7},	-- position where boss spawn
		chance_to_spawn = 100,	-- chance to spawn the boss %
		storage = 431044	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{
		time = 
		{	
			"14:00", "18:00", "22:00"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 1200,
		spawn_location= "Nightstalker Spawn",
		boss_name = "Captain Jones",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=2683, y=1333, z=7},	-- position where boss spawn
		chance_to_spawn = 25,	-- chance to spawn the boss %
		storage = 431054	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{
		time = 
		{	
			"16:00", "23:00"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 1200,
		spawn_location= "Little Devil Spawn",
		boss_name = "Zarabustor",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=350, y=841, z=10},	-- position where boss spawn
		chance_to_spawn = 25,	-- chance to spawn the boss %
		storage = 431055	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{
		time = 
		{	
			"15:00", "19:00"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 250,
		spawn_location= "Serpent Spawn Spawn",
		boss_name = "Donkey",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=1117, y=857, z=7},	-- position where boss spawn
		chance_to_spawn = 25,	-- chance to spawn the boss %
		storage = 431056	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{
		time = 
		{	
			"6:00", "13:00", "17:30"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 1200,
		spawn_location= "Plaguesmith Spawn",
		boss_name = "Kingly Deer",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=1530, y=786, z=7},	-- position where boss spawn
		chance_to_spawn = 25,	-- chance to spawn the boss %
		storage = 431057	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{
		time = 
		{	
			"4:00", "16:30", "22:30"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 800,
		spawn_location= "Quara Spawn",
		boss_name = "Manta Ray",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=2400, y=1369, z=7},	-- position where boss spawn
		chance_to_spawn = 100,	-- chance to spawn the boss %
		storage = 431058	-- storage to indicate if the boss spawned or no
	},
--**********************************************************************************************************************
	{
		time = 
		{	
			"3:00", "15:30", "20:30"	-- time by hours to spawn
		},
		cast_message = true,
		needed_level = true,
		level_to_enter = 2500,
		spawn_location= "Scaleborn",
		boss_name = "Emerald Raven",	-- boss name
		time_to_spawn = 1,	-- time by minutes to spawn the boss
		time_to_remove = 2,	-- time by hours to remove the boss
		boss_pos = {x=5610, y=2921, z=9},	-- position where boss spawn
		chance_to_spawn = 40,	-- chance to spawn the boss %
		storage = 431059	-- storage to indicate if the boss spawned or no
	}
}

function BossesSpawnSystem()
	for i = 1, #config do
		local time_to_check = config[i].time
		for z = 1, #time_to_check do
			if time_to_check[z] == os.date("%H:%M") then
				local function deSummonBoss()
					local boss = getCreatureByName(config[i].boss_name)
					if boss then
						doRemoveCreature(boss)
						doSetStorage(config[i].storage, 0)
						doBroadcastMessage(""..config[i].boss_name.." has been removed.")
					end
				end
				local function summonBoss()
					doCreateMonster(config[i].boss_name, config[i].boss_pos, false, true)
					doSendMagicEffect(config[i].boss_pos, CONST_ME_TELEPORT)
					doSetStorage(config[i].storage, 1)
					addEvent(deSummonBoss, config[i].time_to_remove * 60 * 60 * 1000)	-- time by hours
					doBroadcastMessage(""..config[i].boss_name.." has spawned at "..config[i].spawn_location..".")
				end
				if (math.random(0, 100) <= config[i].chance_to_spawn) then
					addEvent(summonBoss, config[i].time_to_spawn * 60 * 1000)	-- time by minutes
					if config[i].cast_message == true then
						if config[i].needed_level == true then
							doBroadcastMessage(""..config[i].boss_name.." will spawn in "..config[i].time_to_spawn.." minute(s) at "..config[i].spawn_location..". It will disappear after "..config[i].time_to_remove.." hours if not killed. You need to be at least level "..config[i].level_to_enter.." to enter the teleport.")
						else
							doBroadcastMessage(""..config[i].boss_name.." will spawn in "..config[i].time_to_spawn.." minute(s) at "..config[i].spawn_location..". It will disappear after "..config[i].time_to_remove.." hours if not killed.")
					end
					end
				end
			end
		end
	end
	return true
end

