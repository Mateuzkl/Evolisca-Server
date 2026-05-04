local config = {
	["Glooth Bomb"] = {
		name = "Glooth Bomb",
		pos = {x = 145, y = 531, z = 13},
		storage = 431017,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Eldritchbane"] = {
		name = "Eldritchbane",
		pos = {x = 2145, y = 476, z = 7},
		storage = 431024,
		time_to_spawn = 2 * 60 * 60	-- 3 hour
	},
	["Frostbite"] = {
		name = "Frostbite",
		pos = {x = 2191, y = 555, z = 8},
  		storage = 431025,
		time_to_spawn = 2 * 60 * 60	-- 3 hour
	},
	["Ise"] = {
		name = "Ise",
		pos = {x = 2363, y = 289, z = 7},
  		storage = 431026,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Blackbeard the Ruthless"] = {
		name = "Blackbeard the Ruthless",
		pos = {x = 228, y = 1136, z = 7},
  		storage = 431027,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Senkken"] = {
		name = "Senkken",
		pos = {x = 2499, y = 291, z = 7},
		storage = 431028,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Tyrn"] = {
		name = "Tyrn",
		pos = {x =291, y =1215, z =7},
		storage = 431029,
		time_to_spawn = 3 * 60 * 60	-- 3 hour
	},
	["Cerberus"] = {
		name = "Cerberus",
		pos = {x = 2691, y = 1226, z = 13},
		storage = 431033,
		time_to_spawn = 1 * 60 * 60	-- 1 hour
	},
	["Demon Visco"] = {
		name = "Demon Visco",
		pos = {x = 2376, y = 46, z = 7},
		storage = 431032,
		time_to_spawn = 4 * 60 * 60	-- 4 hour
	},
	["Shenlong Lord"] = {
		name = "Shenlong Lord",
		pos = {x = 2607, y = 451, z = 15},
		storage = 431034,
		time_to_spawn = 4 * 60 * 60	-- 4 hour
	},
	["Savage King"] = {
		name = "Savage King",
		pos = {x = 1551, y = 3047, z = 7},
		storage = 431035,
		time_to_spawn = 2 * 60 * 60	-- 4 hour
	},
	["Gorillion"] = {
		name = "Gorillion",
		pos = {x = 2581, y = 1097, z = 15},
		storage = 431036,
		time_to_spawn = 5 * 60 * 60	-- 4 hour
	},
	["Arcanum"] = {
		name = "Arcanum",
		pos = {x = 2083, y = 1220, z = 15},
		storage = 431037,
		time_to_spawn = 6 * 60 * 60	-- 6 hour
	},
	["Sorcelight"] = {
		name = "Sorcelight",
		pos = {x = 2678, y = 1375, z = 15},
		storage = 431038,
		time_to_spawn = 6 * 60 * 60	-- 6 hour
	},
	["Grimreaper"] = {
		name = "Grimreaper",
		pos = {x = 2251, y = 1634, z = 15},
		storage = 431039,
		time_to_spawn = 10 * 60 * 60	-- 6 hour
	},
	["Nyx"] = {
		name = "Nyx",
		pos = {x = 5832, y = 3216, z = 9},
		storage = GlobalStorageKeys.nyx_boss,
		time_to_spawn = 4 * 60 * 60	-- 6 hour
	},
	["Chillax"] = {
		name = "Chillax",
		pos = {x = 1723, y = 3122, z = 7},
		storage = GlobalStorageKeys.chillax_boss,
		time_to_spawn = 10 * 60 * 60	-- 6 hour
	},
	["Snowdrake"] = {
		name = "Snowdrake",
		pos = {x = 2078, y = 3122, z = 5},
		storage = GlobalStorageKeys.snowdrake_boss,
		time_to_spawn = 10 * 60 * 60	-- 6 hour
	},
	["Ebon Tidecaller"] = {
		name = "Ebon Tidecaller",
		pos = {x = 5932, y = 3284, z = 7},
		storage = GlobalStorageKeys.ebon_tidecaller_boss,
		time_to_spawn = 4 * 60 * 60	-- 4 hour
	}
}

function onThink(interval)
for i, boss in pairs(config) do
	if getStorage(boss.storage) <= os.time() and getStorage(boss.storage) > 0 then
		doCreateMonster(boss.name, boss.pos, false, true)
		doSendMagicEffect(boss.pos, CONST_ME_TELEPORT)
		doSetStorage(boss.storage, 0)
	end	
end
return true
end