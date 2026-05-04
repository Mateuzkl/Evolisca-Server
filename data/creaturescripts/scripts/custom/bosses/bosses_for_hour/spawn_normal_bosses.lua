local config = {
	["Glooth Bomb"] = {
		name = "Glooth Bomb",
		pos = {x = 145, y = 531, z = 13},
		storage = GlobalStorageKeys.glooth_bomb,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Eldritchbane"] = {
		name = "Eldritchbane",
		pos = {x = 2145, y = 476, z = 7},
		storage = GlobalStorageKeys.eldritchbane_boss,
		time_to_spawn = 2 * 60 * 60	-- 3 hour
	},
	["Frostbite"] = {
		name = "Frostbite",
		pos = {x = 2191, y = 555, z = 8},
  		storage = GlobalStorageKeys.frostbite_boss,
		time_to_spawn = 2 * 60 * 60	-- 3 hour
	},
	["Ise"] = {
		name = "Ise",
		pos = {x = 2363, y = 289, z = 7},
  		storage = GlobalStorageKeys.ise_boss,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Blackbeard the Ruthless"] = {
		name = "Blackbeard the Ruthless",
		pos = {x = 228, y = 1136, z = 7},
  		storage = GlobalStorageKeys.pirate_hourly_boss,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Senkken"] = {
		name = "Senkken",
		pos = {x = 2499, y = 291, z = 7},
		storage = GlobalStorageKeys.senkken_boss,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Tyrn"] = {
		name = "Tyrn",
		pos = {x =291, y =1215, z =7},
		storage = GlobalStorageKeys.tyrn_boss,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Cerberus"] = {
		name = "Cerberus",
		pos = {x = 2691, y = 1226, z = 13},
		storage = GlobalStorageKeys.cerberus_boss,
		time_to_spawn = 1 * 60 * 60	-- 1 hour
	},
	["Demon Visco"] = {
		name = "Demon Visco",
		pos = {x = 2376, y = 46, z = 7},
		storage = GlobalStorageKeys.demon_visco_boss,
		time_to_spawn = 4 * 60 * 60	-- 4 hour
	},
	["Shenlong Lord"] = {
		name = "Shenlong Lord",
		pos = {x = 2607, y = 451, z = 15},
		storage = GlobalStorageKeys.shenlong_lord_boss,
		time_to_spawn = 4 * 60 * 60	-- 4 hour
	},
	["Savage King"] = {
		name = "Savage King",
		pos = {x = 1546, y = 3001, z = 7},
		storage = GlobalStorageKeys.savage_king_boss,
		time_to_spawn = 2 * 60 * 60	-- 4 hour
	},
	["Gorillion"] = {
		name = "Gorillion",
		pos = {x = 2581, y = 1097, z = 15},
		storage = GlobalStorageKeys.gorillion_boss,
		time_to_spawn = 5 * 60 * 60	-- 4 hour
	},
	["Arcanum"] = {
		name = "Arcanum",
		pos = {x = 2083, y = 1220, z = 15},
		storage = GlobalStorageKeys.arcanum_boss,
		time_to_spawn = 6 * 60 * 60	-- 6 hour
	},
	["Sorcelight"] = {
		name = "Sorcelight",
		pos = {x = 2678, y = 1375, z = 15},
		storage = GlobalStorageKeys.sorcelight_boss,
		time_to_spawn = 6 * 60 * 60	-- 6 hour
	},
	["Grimreaper"] = {
		name = "Grimreaper",
		pos = {x = 2251, y = 1634, z = 15},
		storage = GlobalStorageKeys.grimreaper_boss,
		time_to_spawn = 10 * 60 * 60	-- 6 hour
	},
	["Nyx"] = {
		name = "Nyx",
		pos = {x = 5830, y = 3112, z = 9},
		storage = GlobalStorageKeys.nyx_boss,
		time_to_spawn = 4 * 60 * 60	-- 6 hour
	},
	["Chillax"] = {
		name = "Chillax",
		pos = {x = 1723, y = 3122, z = 7},
		storage = GlobalStorageKeys.chillax_boss,
		time_to_spawn = 10 * 60 * 60	-- 6 hour
	}
}

function onDeath(cid, corpse, deathList, pos)
	if isMonster(cid) then
		local boss = config[getCreatureName(cid)]
		if boss then
    		local function respawnBoss()
    			doCreateMonster(boss.name, boss.pos, false, true)
    			doSendMagicEffect(boss.pos, CONST_ME_TELEPORT)
    			doSetStorage(boss.storage, 0)
			end
    		addEvent(respawnBoss, boss.time_to_spawn * 1000)
    		doSetStorage(boss.storage, math.floor(os.time() + boss.time_to_spawn))
    	end
    end
	return true
end
