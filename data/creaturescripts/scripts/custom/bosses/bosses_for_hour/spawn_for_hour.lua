local bosses = {
	{name = "Infectanus", 		storage = GlobalStorageKeys.infectanus, 		time_to_spawn = 1 * 60 * 60,	 outfit = {type = 356},		cooldown = math.max(getStorage(GlobalStorageKeys.infectanus) - os.time(), 0)},
	{name = "Ward Barbarian",	storage = GlobalStorageKeys.ward_barbarian,		time_to_spawn = 1 * 60 * 60,	 outfit = {type = 264}, 	cooldown = math.max(getStorage(GlobalStorageKeys.ward_barbarian) - os.time(), 0)},
	{name = "Death Mage",	    storage = GlobalStorageKeys.death_mage_boss2,	time_to_spawn = 1 * 60 * 60,	 outfit = {type = 555}, 	cooldown = math.max(getStorage(GlobalStorageKeys.death_mage_boss2) - os.time(), 0)},
	{name = "Ethershreck", 		storage = GlobalStorageKeys.ethershreck, 		time_to_spawn = 1 * 60 * 60, 	 outfit = {type = 351}, 	cooldown = math.max(getStorage(GlobalStorageKeys.ethershreck) - os.time(), 0)},
	{name = "Dracola",			storage = GlobalStorageKeys.dracola, 			time_to_spawn = 1 * 60 * 60, 	 outfit = {type = 231}, 	cooldown = math.max(getStorage(GlobalStorageKeys.dracola) - os.time(), 0)},
	{name = "Actors Power",		storage = GlobalStorageKeys.actors_power, 		time_to_spawn = 1 * 60 * 60, 	 outfit = {type = 1752}, 	cooldown = math.max(getStorage(GlobalStorageKeys.actors_power) - os.time(), 0)},
	{name = "Cerberus",		storage = GlobalStorageKeys.cerberus_boss, 		time_to_spawn = 1 * 60 * 60, 	 outfit = {type = 2060}, 	cooldown = math.max(getStorage(GlobalStorageKeys.cerberus_boss) - os.time(), 0)},
	{name = "Ancient Fungus",	storage = GlobalStorageKeys.ancient_fungus,		time_to_spawn = 1 * 60 * 60, 	 outfit = {type = 488},	 	cooldown = math.max(getStorage(GlobalStorageKeys.ancient_fungus) - os.time(), 0)},
	{name = "Eldritchbane",	    storage = GlobalStorageKeys.eldritchbane_boss,	time_to_spawn = 2 * 60 * 60,	 outfit = {type = 2085}, 	cooldown = math.max(getStorage(GlobalStorageKeys.eldritchbane_boss) - os.time(), 0)},
	{name = "Frostbite",	    storage = GlobalStorageKeys.frostbite_boss,	time_to_spawn = 2 * 60 * 60,	 outfit = {type = 1902}, 	cooldown = math.max(getStorage(GlobalStorageKeys.frostbite_boss) - os.time(), 0)},
	{name = "Ise",	    storage = GlobalStorageKeys.ise_boss,	time_to_spawn = 3 * 60 * 60,	 outfit = {type = 1903}, 	cooldown = math.max(getStorage(GlobalStorageKeys.ise_boss) - os.time(), 0)},
	{name = "Blackbeard the Ruthless",	    storage = GlobalStorageKeys.pirate_hourly_boss,	time_to_spawn = 3 * 60 * 60,	 outfit = {type = 1679}, 	cooldown = math.max(getStorage(GlobalStorageKeys.pirate_hourly_boss) - os.time(), 0)},
	{name = "Senkken",	    storage = GlobalStorageKeys.senkken_boss,	time_to_spawn = 3 * 60 * 60,	 outfit = {type = 988}, 	cooldown = math.max(getStorage(GlobalStorageKeys.senkken_boss) - os.time(), 0)},
	{name = "Tyrn",	    storage = GlobalStorageKeys.tyrn_boss,	time_to_spawn = 3 * 60 * 60,	 outfit = {type = 562}, 	cooldown = math.max(getStorage(GlobalStorageKeys.tyrn_boss) - os.time(), 0)},
	{name = "Glooth Bomb", 		storage = GlobalStorageKeys.glooth_bomb, 		time_to_spawn = 3 * 60 * 60, 	 outfit = {type = 680}, 	cooldown = math.max(getStorage(GlobalStorageKeys.glooth_bomb) - os.time(), 0)},
	{name = "Ashee", 		storage = GlobalStorageKeys.ashee_boss, 		time_to_spawn = 12 * 60 * 60, 	 outfit = {type = 149}, 	cooldown = math.max(getStorage(GlobalStorageKeys.ashee_boss) - os.time(), 0)},
	{name = "Cinnamon Ibex", 		storage = GlobalStorageKeys.cinnamon_ibex_boss, 		time_to_spawn = 12 * 60 * 60, 	 outfit = {type = 1971}, 	cooldown = math.max(getStorage(GlobalStorageKeys.cinnamon_ibex_boss) - os.time(), 0)},
	{name = "Demon Visco", 		storage = GlobalStorageKeys.demon_visco_boss, 		time_to_spawn = 4 * 60 * 60, 	 outfit = {type = 556}, 	cooldown = math.max(getStorage(GlobalStorageKeys.demon_visco_boss) - os.time(), 0)},
	{name = "Shenlong Lord", 		storage = GlobalStorageKeys.shenlong_lord_boss, 		time_to_spawn = 4 * 60 * 60, 	 outfit = {type = 2208}, 	cooldown = math.max(getStorage(GlobalStorageKeys.shenlong_lord_boss) - os.time(), 0)},
	{name = "Savage King", 		storage = GlobalStorageKeys.savage_king_boss, 		time_to_spawn = 2 * 60 * 60, 	 outfit = {type = 1659}, 	cooldown = math.max(getStorage(GlobalStorageKeys.savage_king_boss) - os.time(), 0)},
	{name = "Gorillion", 		storage = GlobalStorageKeys.gorillion_boss, 		time_to_spawn = 5 * 60 * 60, 	 outfit = {type = 2169}, 	cooldown = math.max(getStorage(GlobalStorageKeys.gorillion_boss) - os.time(), 0)},
	{name = "Arcanum", 		storage = GlobalStorageKeys.arcanum_boss, 		time_to_spawn = 6 * 60 * 60, 	 outfit = {type = 1732}, 	cooldown = math.max(getStorage(GlobalStorageKeys.arcanum_boss) - os.time(), 0)},
	{name = "Sorcelight", 		storage = GlobalStorageKeys.sorcelight_boss, 		time_to_spawn = 6 * 60 * 60, 	 outfit = {type = 1729}, 	cooldown = math.max(getStorage(GlobalStorageKeys.sorcelight_boss) - os.time(), 0)},
	{name = "Grimreaper", 		storage = GlobalStorageKeys.grimreaper_boss, 		time_to_spawn = 10 * 60 * 60, 	 outfit = {type = 2084}, 	cooldown = math.max(getStorage(GlobalStorageKeys.grimreaper_boss) - os.time(), 0)},
	{name = "Nyx", 		storage = GlobalStorageKeys.nyx_boss, 		time_to_spawn = 4 * 60 * 60, 	 outfit = {type = 1306}, 	cooldown = math.max(getStorage(GlobalStorageKeys.nyx_boss) - os.time(), 0)},
	{name = "Chillax", 		storage = GlobalStorageKeys.chillax_boss, 		time_to_spawn = 10 * 60 * 60, 	 outfit = {type = 1807}, 	cooldown = math.max(getStorage(GlobalStorageKeys.chillax_boss) - os.time(), 0)},
	{name = "Snowdrake", 		storage = GlobalStorageKeys.snowdrake_boss, time_to_spawn = 10 * 60 * 60, 	 outfit = {type = 1660}, 	cooldown = math.max(getStorage(GlobalStorageKeys.snowdrake_boss) - os.time(), 0)},
	{name = "Lizard High Guard", 		storage = GlobalStorageKeys.lizard_high_guard_boss, time_to_spawn = 1 * 60 * 60, outfit = {type = 337}, 	cooldown = math.max(getStorage(GlobalStorageKeys.lizard_high_guard_boss) - os.time(), 0)},
	{name = "Ebon Tidecaller", 		storage = GlobalStorageKeys.ebon_tidecaller_boss, time_to_spawn = 4 * 60 * 60, outfit = {type = 2330}, 	cooldown = math.max(getStorage(GlobalStorageKeys.ebon_tidecaller_boss) - os.time(), 0)},
	}
function onDeath(cid, corpse, deathList, pos)
    if not isMonster(cid) then
		return true
	end
				local flag = false
				local tempStorage, tempTime = 0
        for _, boss in ipairs(bosses) do
            if boss.name == getCreatureName(cid) then
				tempStorage = boss.storage
				tempTime = boss.time_to_spawn
				if boss.daily or boss.weekly then
					if boss.daily then
						if boss.daily == true then
							doSetStorage(tempStorage, -1)
						end
					elseif boss.weekly then
						if boss.weekly == true then
							doSetStorage(tempStorage, -1)
						end
					end
				else 
					doSetStorage(tempStorage, os.time() + tempTime)
				end
				flag = true
				break
            end
        end
				local test = {
					{name = "Infectanus", 		outfit = {type = 356},	cooldown = getStorage(GlobalStorageKeys.infectanus) - os.time()},
					{name = "Ward Barbarian",	outfit = {type = 264}, 	cooldown = getStorage(GlobalStorageKeys.ward_barbarian) - os.time()},
					{name = "Death Mage",	    outfit = {type = 555}, 	cooldown = getStorage(GlobalStorageKeys.death_mage_boss2) - os.time()},
					{name = "Ethershreck", 		outfit = {type = 351}, 	cooldown = getStorage(GlobalStorageKeys.ethershreck) - os.time()},
					{name = "Dracola",			outfit = {type = 231}, 	cooldown = getStorage(GlobalStorageKeys.dracola) - os.time()},
					{name = "Actors Power",	    outfit = {type = 1752}, cooldown = getStorage(GlobalStorageKeys.actors_power) - os.time()},
					{name = "Cerberus",	    outfit = {type = 2060}, cooldown = getStorage(GlobalStorageKeys.cerberus_boss) - os.time()},
					{name = "Ancient Fungus",	outfit = {type = 488},	cooldown = getStorage(GlobalStorageKeys.ancient_fungus) - os.time()},
					{name = "Lizard High Guard",	outfit = {type = 337},	cooldown = getStorage(GlobalStorageKeys.lizard_high_guard_boss) - os.time()},
					{name = "Eldritchbane",	outfit = {type = 2085},	cooldown = getStorage(GlobalStorageKeys.eldritchbane_boss) - os.time()},
					{name = "Frostbite",	outfit = {type = 1902},	cooldown = getStorage(GlobalStorageKeys.frostbite_boss) - os.time()},
					{name = "Ise",	outfit = {type = 1903},	cooldown = getStorage(GlobalStorageKeys.ise_boss) - os.time()},
					{name = "Blackbeard the Ruthless",	outfit = {type = 1679},	cooldown = getStorage(GlobalStorageKeys.pirate_hourly_boss) - os.time()},
					{name = "Senkken",	outfit = {type = 988},	cooldown = getStorage(GlobalStorageKeys.senkken_boss) - os.time()},
					{name = "Tyrn",	outfit = {type = 562},	cooldown = getStorage(GlobalStorageKeys.tyrn_boss) - os.time()},
					{name = "Glooth Bomb", 		outfit = {type = 680}, 	cooldown = getStorage(GlobalStorageKeys.glooth_bomb) - os.time()},
					{name = "Ashee", 		outfit = {type = 149}, 	cooldown = getStorage(GlobalStorageKeys.ashee_boss) - os.time()},
					{name = "Cinnamon Ibex", 		outfit = {type = 1971}, 	cooldown = getStorage(GlobalStorageKeys.cinnamon_ibex_boss) - os.time()},
					{name = "Demon Visco", 		outfit = {type = 556}, 	cooldown = getStorage(GlobalStorageKeys.demon_visco_boss) - os.time()},
					{name = "Shenlong Lord", 		outfit = {type = 2208}, 	cooldown = getStorage(GlobalStorageKeys.shenlong_lord_boss) - os.time()},
					{name = "Savage King", 		outfit = {type = 1659}, 	cooldown = getStorage(GlobalStorageKeys.savage_king_boss) - os.time()},
					{name = "Gorillion", 		outfit = {type = 2169}, 	cooldown = getStorage(GlobalStorageKeys.gorillion_boss) - os.time()},
					{name = "Arcanum", 		outfit = {type = 1732}, 	cooldown = getStorage(GlobalStorageKeys.arcanum_boss) - os.time()},
					{name = "Sorcelight", 		outfit = {type = 1729}, 	cooldown = getStorage(GlobalStorageKeys.sorcelight_boss) - os.time()},
					{name = "Grimreaper", 		outfit = {type = 2084}, 	cooldown = getStorage(GlobalStorageKeys.grimreaper_boss) - os.time()},
					{name = "Nyx", 		outfit = {type = 1306}, 	cooldown = getStorage(GlobalStorageKeys.nyx_boss) - os.time()},
					{name = "Chillax", 		outfit = {type = 1807}, 	cooldown = getStorage(GlobalStorageKeys.chillax_boss) - os.time()},
					{name = "Snowdrake", 		outfit = {type = 1660}, 	cooldown = getStorage(GlobalStorageKeys.snowdrake_boss) - os.time()},
					{name = "Ebon Tidecaller", 		outfit = {type = 1660}, 	cooldown = getStorage(GlobalStorageKeys.ebon_tidecaller_boss) - os.time()}
				}
				local jsonData = json.encode({action = "start", data = test})
		if flag == true then
			local players = getPlayersOnline()
			for _, pid in ipairs(players) do
				print(getStorage(GlobalStorageKeys.zorah_boss))
				doSendPlayerExtendedOpcode(pid, 203, jsonData)
			end
		end
    return true
end

