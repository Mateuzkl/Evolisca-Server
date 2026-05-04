

function onExtendedOpcode(cid, opcode, buffer)
	if opcode == 203 then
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
		if not action then
			return false
		end

			local bossesData  = {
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
					{name = "Ebon Tidecaller", 		outfit = {type = 2330}, 	cooldown = getStorage(GlobalStorageKeys.ebon_tidecaller_boss) - os.time()}
				}

		if action == "getInfo" then
			doSendPlayerExtendedOpcode(cid,203, json.encode({action = "start", data = bossesData}))
		end
	end
	return true
end
