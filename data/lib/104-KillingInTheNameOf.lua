--[[
	TODO
		Unite all related variables / functions in a table
		rewrite functions like "getTasksByPlayer" to "Player.getTasks"
		]]


		RANK_NONE = 0
		RANK_JOIN = 1
		RANK_HUNTSMAN = 2
		RANK_RANGER = 3
		RANK_BIGGAMEHUNTER = 4
		RANK_TROPHYHUNTER = 5
		RANK_ELITEHUNTER = 6
		
		REWARD_MONEY = 1
		REWARD_EXP = 2
		REWARD_ACHIEVEMENT = 3
		REWARD_STORAGE = 4
		REWARD_POINT = 5
		REWARD_STORE = 6
		REWARD_ITEM = 7
		REWARD_LEVEL = 8
		REWARD_STONE = 9

		
		QUESTSTORAGE_BASE = 1500
		JOIN_STOR = 100157
		KILLSSTORAGE_BASE = 65000
		REPEATSTORAGE_BASE = 48950
		POINTSSTORAGE = 2500
		STORESTORAGE = 25004
		startedTaskStorage = 750000
	ranks = {
		[RANK_NONE] = "Beginner",
		[RANK_JOIN] = "Novice",
		[RANK_HUNTSMAN] = "BeastMaster",
		[RANK_RANGER] = "Voidmaster",
		[RANK_BIGGAMEHUNTER] = "Grand Voidmaster",
		[RANK_TROPHYHUNTER] = "Grand Trophy Hunter",
		[RANK_TROPHYHUNTER] = "Grand Elite Hunter",
	}
	tasks ={
		[1] = {required = 100, outfit = {type = 26}, name = "Rotworm", level = {8, 50000}, premium = false, monsters = {"carrion worm", "rotworm"}, rewards = {{type = "exp", value = {4000}},{type = "points", value = {1}},{type = "item", value = {2160, 5}}}},
		[2] = {required = 100, outfit = {type = 5}, name = "Orc", level = {8, 50000}, premium = false, monsters = {"orc"}, rewards = {{type = "exp", value = {10000}},{type = "points", value = {1}},{type = "store", value = {0}},{type = "item", value = {2160, 5}}}},
		[3] = {required = 100, outfit = {type = 33}, name = "Skeleton", level = {8, 50000}, premium = false, monsters = {"skeleton"}, rewards = {{type = "exp", value = {20000}},{type = "points", value = {1}},{type = "store", value = {0}},{type = "item", value = {2160, 8}}}},
		[4] = {required = 100, outfit = {type = 25}, name = "Minotaur", level = {8, 50000}, premium = false, monsters = {"minotaur"}, rewards = {{type = "exp", value = {25000}},{type = "points", value = {1}},{type = "store", value = {0}},{type = "item", value = {2160, 8}}}},
		[5] = {required = 150, outfit = {type = 277}, name = "Cyclops", level = {8, 50000}, premium = false, monsters = {"cyclops","cyclops smith"}, rewards = {{type = "exp", value = {270000}},{type = "points", value = {1}},{type = "item", value = {2160, 10}}}},
		[6] = {required = 200, outfit = {type = 37}, name = "Demon Skeleton", level = {8, 50000}, premium = false, monsters = {"demon skeleton"}, rewards = {{type = "exp", value = {800000}},{type = "points", value = {1}},{type = "item", value = {2160, 15}}}},
		[7] = {required = 300, outfit = {type = 34}, name = "Dragon", level = {8, 55000}, isBoss = "Demodras", premium = false, monsters = {"dragon"}, rewards = {{type = "exp", value = {1800000}},{type = "storage", value = {350201, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[8] = {required = 200, outfit = {type = 299}, name = "Bog Raider", level = {8, 50000}, premium = false, monsters = {"bog raider"}, rewards = {{type = "exp", value = {2000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[9] = {required = 300, outfit = {type = 347}, name = "Wailing Widow", level = {8, 55000}, isBoss = "The Old Widow", premium = false, monsters = {"wailing widow"}, rewards = {{type = "exp", value = {3000000}},{type = "storage", value = {350202, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		--***************************************************************************************************************************************************************************************************************************************************************************************************************************
		[10] = {required = 500, outfit = {type = 275}, name = "Sea Serpent", level = {200, 50000}, premium = false, monsters = {"sea serpent"}, rewards = {{type = "exp", value = {7000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[11] = {required = 700, outfit = {type = 73}, name = "Hero", level = {200, 55000}, isBoss = "Elite Akrabuut", premium = false, monsters = {"hero"}, rewards = {{type = "exp", value = {9000000}},{type = "storage", value = {350203, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[12] = {required = 500, outfit = {type = 39}, name = "Dragon Lord", level = {200, 50000}, premium = false, monsters = {"dragon lord"}, rewards = {{type = "exp", value = {10000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[13] = {required = 500, outfit = {type = 220}, name = "Serpent Spawn", level = {200, 50000}, premium = false, monsters = {"serpent spawn"}, rewards = {{type = "exp", value = {12000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[14] = {required = 700, outfit = {type = 121}, name = "Hydra", level = {200, 55000}, isBoss = "The Many", premium = false, monsters = {"hydra"}, rewards = {{type = "exp", value = {18200000}},{type = "storage", value = {350204, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[15] = {required = 500, outfit = {type = 330}, name = "Medusa", level = {200, 50000}, premium = false, monsters = {"medusa"}, rewards = {{type = "exp", value = {14000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
		[16] = {required = 500, outfit = {type = 9}, name = "Necromancer", level = {200, 50000}, premium = false, monsters = {"necromancer"}, rewards = {{type = "exp", value = {16000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},																								
		[17] = {required = 500, outfit = {type = 248}, name = "Frost Dragon", level = {200, 50000}, premium = true, monsters = {"frost dragon"}, rewards = {{type = "exp", value = {18000000}},{type = "points", value = {2}},{type = "item", value = {40407, 1}}}},	
		[18] = {required = 700, outfit = {type = 149, head = 94, body = 77, legs = 96, feet = 0, addons = 3}, name = "Fury", level = {200, 55000}, isBoss = "Furyosa", premium = false, monsters = {"fury"}, rewards = {{type = "exp", value = {23400000}},{type = "storage", value = {350205, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},																									
		[19] = {required = 500, outfit = {type = 130, head = 19, body = 71, legs = 128, feet = 128, addons = 1}, name = "Warlock", level = {200, 50000}, premium = false, monsters = {"warlock"}, rewards = {{type = "exp", value = {19000000}},{type = "item", value = {40407, 2}},{type = "points", value = {2}}}},			
		[20] = {required = 500, outfit = {type = 78}, name = "Banshee", level = {200, 50000}, premium = false, monsters = {"banshee"}, rewards = {{type = "exp", value = {21000000}},{type = "item", value = {40407, 2}},{type = "points", value = {2}}}},																										
		[21] = {required = 700, outfit = {type = 322}, name = "Hellspawn", level = {200, 50000}, premium = false, monsters = {"hellspawn"}, rewards = {{type = "exp", value = {21000000}},{type = "item", value = {40407, 2}},{type = "points", value = {2}}}},		
		[22] = {required = 700, outfit = {type = 397}, name = "servants", level = {200, 50000}, premium = false, monsters = {"diamond servant", "golden servant", "iron servant"}, rewards = {{type = "exp", value = {23000000}},{type = "storage", value = {679014, 1}},{type = "item", value = {40407, 2}},{type = "points", value = {2}}}},																								
		[23] = {required = 700, outfit = {type = 133, head = 95, body = 95, legs = 95, feet = 95, addons = 3}, name = "Darks", level = {200, 50000}, premium = false, monsters = {"dark apprentice", "dark magician", "dark monk"}, rewards = {{type = "exp", value = {12000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
	    [24] = {required = 700, outfit = {type = 131, head = 95, body = 95, legs = 95, feet = 95, addons = 3}, name = "Black Knight", level = {200, 50000}, premium = false, monsters = {"black knight"}, rewards = {{type = "exp", value = {16000000}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},
	    [25] = {required = 900, outfit = {type = 63}, name = "Elves", level = {200, 50000}, premium = false, isBoss = "Elf Royal", monsters = {"elf arcanist", "elf scout"}, rewards = {{type = "exp", value = {18600500}},{type = "stone", value = {41048, 1}},{type = "points", value = {1}},{type = "storage", value = {350212, 1}},{type = "item", value = {40407, 1}}}},
		[26] = {required = 700, outfit = {type = 130, head = 78, body = 76, legs = 94, feet = 115, addons = 2}, name = "Infernalists", level = {500, 50000}, premium = false, monsters = {"infernalist"}, rewards = {{type = "exp", value = {30000000}},{type = "stone", value = {41048, 1}},{type = "points", value = {2}},{type = "item", value = {40407, 2}}}},
		--***************************************************************************************************************************************************************************************************************************************************************************************************************************
		[27] = {required = 1000, outfit = {type = 935}, name = "Orclops Ravager", level = {600, 50000}, premium = false, monsters = {"orclops ravager"}, rewards = {{type = "exp", value = {30000000}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[28] = {required = 1000, outfit = {type = 933}, name = "Shaper Matriarch", level = {600, 50000}, premium = false, monsters = {"shaper matriarch"}, rewards = {{type = "exp", value = {30000000}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[29] = {required = 1500, outfit = {type = 561}, name = "Elder Wyrm", level = {600, 55000}, isBoss = "Plagirath", monsters = {"elder wyrm"}, premium = false, rewards = {{type = "exp", value = {30000000}},{type = "storage", value = {350215, 1}},{type = "stone", value = {41048, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 2}}}},
		[30] = {required = 1000, outfit = {type = 321}, name = "Nightmare Scion", level = {600, 50000}, premium = false, monsters = {"nightmare scion"}, rewards = {{type = "exp", value = {30000000}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[31] = {required = 1000, outfit = {type = 245}, name = "Nightmare", level = {600, 50000}, premium = false, monsters = {"nightmare"}, rewards = {{type = "exp", value = {35000000}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[32] = {required = 1000, outfit = {type = 2195}, name = "Royal Man", level = {600, 50000}, premium = false, monsters = {"royal man"}, rewards = {{type = "exp", value = {43000000}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[33] = {required = 1000, outfit = {type = 1364}, name = "Jungle Beasts", level = {600, 50000}, premium = false, monsters = {"jungle beasts"}, rewards = {{type = "exp", value = {43000000}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[34] = {required = 1000, outfit = {type = 351}, name = "Ghastly Dragon", level = {600, 50000}, premium = false, monsters = {"ghastly dragon"}, rewards = {{type = "exp", value = {28000000}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},																										
		[35] = {required = 1500, outfit = {type = 362}, name = "Draken Elite", level = {600, 55000}, isBoss = "paiz the pauperizer", premium = false, monsters = {"draken elite"}, rewards = {{type = "exp", value = {30000000}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350206, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 2}}}},																										
		[36] = {required = 1000, outfit = {type = 231}, name = "Undead Dragon", level = {600, 50000}, premium = false, monsters = {"undead dragon"}, rewards = {{type = "exp", value = {30000000}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},	
		[37] = {required = 1500, outfit = {type = 55}, name = "Behemoth", level = {600, 55000}, isBoss = "Stonecracker", monsters = {"behemoth"}, premium = false, rewards = {{type = "exp", value = {34000000}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350207, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 2}}}},
		[38] = {required = 1000, outfit = {type = 344}, name = "Lizard Chosen", level = {600, 50000}, premium = false, monsters = {"lizard chosen"}, rewards = {{type = "exp", value = {35000000}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[39] = {required = 1700, outfit = {type = 300}, name = "Grim Reaper", level = {600, 55000}, isBoss = "Heartless", premium = false, monsters = {"grim reaper"}, rewards = {{type = "exp", value = {40000000}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350208, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 2}}}},	
		[40] = {required = 1700, outfit = {type = 46}, name = "Quara", level = {600, 50000}, premium = false, isBoss = "Quara Pincher Scout", monsters = {"quara constrictor", "quara hydromancer", "quara mantassin", "quara predator"}, rewards = {{type = "exp", value = {40000000}},{type = "points", value = {1}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350223, 1}},{type = "item", value = {40407, 1}}}},
		[41] = {required = 1700, outfit = {type = 1143}, name = "Alptramun", level = {600, 50000}, premium = false, isBoss = "Bloodback", monsters = {"alptramun"}, rewards = {{type = "exp", value = {40000000}},{type = "points", value = {1}},{type = "storage", value = {350225, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
		[42] = {required = 1500, outfit = {type = 257}, name = "Ice Island", level = {600, 50000}, premium = true, monsters = {"ice golem", "frost maiden", "tundra troll"}, rewards = {{type = "exp", value = {42000000}},{type = "stone", value = {41048, 1}},{type = "points", value = {3}},{type = "item", value = {40407, 2}}}},
		[43] = {required = 1500, outfit = {type = 1701}, name = "Golden Lord", level = {600, 50000}, premium = false, monsters = {"golden lord"}, rewards = {{type = "exp", value = {43000000}},{type = "item", value = {40407, 2}},{type = "stone", value = {41048, 1}},{type = "points", value = {3}}}},		
		[44] = {required = 1500, outfit = {type = 99}, name = "Lich", level = {600, 50000}, premium = false, monsters = {"lich"}, rewards = {{type = "exp", value = {45000000}},{type = "item", value = {40407, 2}},{type = "stone", value = {41048, 1}},{type = "points", value = {3}}}},		
		[45] = {required = 1500, outfit = {type = 457}, name = "The Hive", level = {600, 50000}, premium = false, monsters = {"spidris", "waspoid", "spitter", "crawler"}, rewards = {{type = "exp", value = {35000000}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
		[46] = {required = 1800, outfit = {type = 243}, name = "Hellfire Fighter", level = {600, 50000}, premium = false, isBoss = "Inferno Blob", monsters = {"hellfire fighter"}, rewards = {{type = "exp", value = {45000000}},{type = "item", value = {40407, 2}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350214, 1}},{type = "points", value = {3}}}},		
		[47] = {required = 2000, outfit = {type = 488}, name = "Fungus", level = {600, 50000}, premium = false, monsters = {"humorless fungus", "humongous fungus", "hideous fungus"}, rewards = {{type = "exp", value = {50000000}},{type = "item", value = {40407, 2}},{type = "stone", value = {41048, 1}},{type = "points", value = {3}}}},																																		
    	[48] = {required = 3000, outfit = {type = 256}, name = "Braindeath", level = {800, 50000}, premium = false, monsters = {"braindeath"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
	    [49] = {required = 3000, outfit = {type = 1214}, name = "Ogre Sage", level = {800, 50000}, premium = false, monsters = {"ogre sage"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
	    [50] = {required = 3000, outfit = {type = 1719}, name = "Mercenary", level = {800, 50000}, premium = false, monsters = {"mercenary", "mercenary ranger"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
	    [51] = {required = 4000, outfit = {type = 2013}, name = "Cursed Ape", level = {800, 50000}, premium = false, isBoss = "Alpha Ape", monsters = {"cursed ape"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350218, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	    [52] = {required = 3000, outfit = {type = 1120}, name = "Malofur Mangrinder", level = {800, 50000}, premium = false, monsters = {"malofur mangrinder"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},
	    [53] = {required = 4000, outfit = {type = 210}, name = "Elder Bonelord", level = {800, 50000}, premium = false, isBoss = "The Evil Eye", monsters = {"elder bonelord"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350224, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	--***************************************************************************************************************************************************************************************************************************************************************************************************************************
	    [54] = {required = 3000, outfit = {type = 1824}, name = "Pirates", level = {1200, 50000}, premium = false, monsters = {"captain bloodbeard", "ironhook corsair", "scourgejaw", "stormy seadevil"}, rewards = {{type = "lvl", value = {1}},{type = "stone", value = {41048, 1}},{type = "points", value = {3}},{type = "item", value = {40407, 4}}}},
	    [55] = {required = 2000, outfit = {type = 247}, name = "Plaguesmith", level = {1200, 50000}, premium = false, monsters = {"plaguesmith"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},																										
		[56] = {required = 2800, outfit = {type = 1883}, name = "Elite Spider", level = {1200, 55000}, isBoss = "Arachnogar", premium = false, monsters = {"elite spider"}, rewards = {{type = "lvl", value = {1}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350209, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 2}}}},																											
		[57] = {required = 2000, outfit = {type = 579}, name = "Nerubian", level = {1200, 50000}, premium = false, monsters = {"nerubian"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 2}}}},	
		[58] = {required = 2800, outfit = {type = 854}, name = "Vexclaw", level = {1200, 55000}, isBoss = "Venomclaw the Tyrant", monsters = {"vexclaw"}, premium = false, rewards = {{type = "lvl", value = {1}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350210, 1}},{type = "points", value = {1}},{type = "item", value = {40407, 1}}}},		
		[59] = {required = 2000, outfit = {type = 87}, name = "Rahemos", level = {1200, 50000}, premium = false, monsters = {"rahemos"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {2}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 3}}}},
		[60] = {required = 2500, outfit = {type = 238}, name = "Defiler", level = {1200, 50000}, isBoss = "War Horse", premium = false, monsters = {"defiler"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350226, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
		[61] = {required = 2500, outfit = {type = 248}, name = "Azure Dragon", level = {1200, 50000}, premium = true, monsters = {"azure dragon"}, rewards = {{type = "lvl", value = {1}},{type = "item", value = {40407, 3}},{type = "stone", value = {41048, 1}},{type = "points", value = {3}}}},		
		[62] = {required = 3500, outfit = {type = 35}, name = "Demon", level = {1200, 55000}, isBoss = "Dreadlord Azazel", premium = false, monsters = {"demon"}, rewards = {{type = "lvl", value = {1}},{type = "storage", value = {350211, 1}},{type = "points", value = {1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},		
		[63] = {required = 3000, outfit = {type = 2137}, name = "Little Devil", level = {1200, 50000}, isBoss = "Devil Man", premium = false, monsters = {"little devil"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350213, 1}},{type = "item", value = {40407, 1}}}},
		[64] = {required = 3000, outfit = {type = 130, head = 94, body = 77, legs = 96, feet = 0, addons = 3}, name = "Dark Sorcerer", level = {1200, 50000}, premium = false, monsters = {"dark sorcerer"}, rewards = {{type = "lvl", value = {1}},{type = "stone", value = {41048, 2}},{type = "item", value = {40407, 4}},{type = "points", value = {3}}}},		
        [65] = {required = 15000, outfit = {type = 590}, name = "Prison", level = {1200, 50000}, premium = false, monsters = {"wetrayed wraith", "blightwalker", "dark torturer", "hellhound", "juggernaut", "demon outcast"}, rewards = {{type = "lvl", value = {1}},{type = "stone", value = {41048, 2}},{type = "points", value = {7}},{type = "item", value = {40407, 6}}}},
	    [66] = {required = 15000, outfit = {type = 584}, name = "Roshamuul", level = {1200, 50000}, premium = false, monsters = {"frazzlemaw", "choking fear", "guzzlemaw", "silencer", "retching horror"}, rewards = {{type = "lvl", value = {1}},{type = "stone", value = {41048, 2}},{type = "points", value = {7}},{type = "item", value = {40407, 6}}}},
	    [67] = {required = 2500, outfit = {type = 320}, name = "Nightstalker", level = {1200, 50000}, premium = false, monsters = {"nightstalker"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {3}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 3}}}},
	    [68] = {required = 15000, outfit = {type = 236}, name = "Destroyer", level = {1200, 50000}, premium = false, monsters = {"destroyer"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {5}},{type = "stone", value = {41048, 2}},{type = "item", value = {40407, 4}}}},
	    [69] = {required = 15000, outfit = {type = 441}, name = "Deepling Warrior", level = {1200, 50000}, premium = false, monsters = {"deepling warrior"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {3}},{type = "stone", value = {41048, 2}},{type = "item", value = {40407, 4}}}},
	    [70] = {required = 15000, outfit = {type = 326}, name = "War Golem", level = {1200, 50000}, premium = false, monsters = {"war golem"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {5}},{type = "stone", value = {41048, 2}},{type = "item", value = {40407, 4}}}},
  --***************************************************************************************************************************************************************************************************************************************************************************************************************************
	    [71] = {required = 15000, outfit = {type = 563}, name = "Acid Hydra", level = {2000, 50000}, premium = false, monsters = {"acid hydra"}, rewards = {{type = "lvl", value = {2}},{type = "points", value = {7}},{type = "stone", value = {41048, 2}},{type = "item", value = {40407, 6}}}},
	    [72] = {required = 15000, outfit = {type = 232}, name = "Lost Soul", level = {2000, 50000}, premium = false, monsters = {"lost soul"}, rewards = {{type = "lvl", value = {2}},{type = "points", value = {7}},{type = "stone", value = {41048, 2}},{type = "item", value = {40407, 6}}}},
        [73] = {required = 15000, outfit = {type = 554}, name = "Mutated Visco", level = {2000, 50000}, premium = false, monsters = {"mutated visco"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {7}},{type = "stone", value = {41048, 2}},{type = "item", value = {40407, 6}}}},
	    [74] = {required = 15000, outfit = {type = 1337}, name = "Ice Lich", level = {2000, 50000}, premium = false, isBoss = "Meghanada", monsters = {"ice lich"}, rewards = {{type = "lvl", value = {1}},{type = "storage", value = {350216, 1}},{type = "points", value = {1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	    [75] = {required = 15000, outfit = {type = 2201}, name = "Shenlong", level = {2000, 50000}, premium = false, monsters = {"shenlong"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {8}},{type = "stone", value = {41048, 3}},{type = "item", value = {40407, 8}}}},
	    [76] = {required = 20000, outfit = {type = 1312}, name = "Rotten Golem", level = {3000, 50000}, premium = false, monsters = {"rotten golem"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [77] = {required = 15000, outfit = {type = 842}, name = "Kroazur", level = {2000, 50000}, premium = false, monsters = {"kroazur"}, rewards = {{type = "lvl", value = {2}},{type = "points", value = {8}},{type = "stone", value = {41048, 3}},{type = "item", value = {40407, 8}}}},   
	    [78] = {required = 15000, outfit = {type = 334}, name = "Draken Warmaster", level = {2000, 50000}, premium = false, monsters = {"draken warmaster"}, rewards = {{type = "lvl", value = {2}},{type = "points", value = {8}},{type = "stone", value = {41048, 3}},{type = "item", value = {40407, 8}}}},	    
	    [79] = {required = 15000, outfit = {type = 2200}, name = "Jungle Warrior", level = {2000, 50000}, isBoss = "Primeval Chieftain", premium = false, monsters = {"jungle warrior"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350217, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	   	[80] = {required = 20000, outfit = {type = 675}, name = "Seacrest Serpent", level = {2500, 50000}, premium = false, monsters = {"seacrest serpent"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [81] = {required = 30000, outfit = {type = 932}, name = "Twisted Shaper", level = {2500, 50000}, premium = false, isBoss = "Kaltharion the Infinite", monsters = {"twisted shaper"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350221, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	    [82] = {required = 25000, outfit = {type = 601}, name = "Metal Gargoyle", level = {3000, 50000}, premium = false, monsters = {"metal gargoyle"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [83] = {required = 20000, outfit = {type = 1038}, name = "Black Vixen", level = {3000, 50000}, premium = false, monsters = {"black vixen"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [84] = {required = 20000, outfit = {type = 856}, name = "Bragrumol", level = {3000, 50000}, premium = false, monsters = {"bragrumol"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [85] = {required = 25000, outfit = {type = 981}, name = "Boogy", level = {3000, 50000}, premium = false, monsters = {"boogy"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [86] = {required = 25000, outfit = {type = 458}, name = "Kollos", level = {3000, 50000}, premium = false, monsters = {"kollos"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [87] = {required = 25000, outfit = {type = 550}, name = "Rorc", level = {3000, 50000}, premium = true, monsters = {"rorc"}, rewards = {{type = "lvl", value = {3}},{type = "points", value = {10}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [88] = {required = 30000, outfit = {type = 1139}, name = "Spiky Carnivor", level = {3000, 50000}, premium = false, isBoss = "Mystiq", monsters = {"spiky carnivor"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350219, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	    [89] = {required = 30000, outfit = {type = 2366}, name = "Golden Dragon", level = {3000, 50000}, premium = false, isBoss = "Silver Dragon", monsters = {"golden dragon"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350227, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	    [90] = {required = 40000, outfit = {type = 551}, name = "Shadow Pupil", level = {4000, 50000}, premium = false, monsters = {"shadow pupil"}, rewards = {{type = "lvl", value = {4}},{type = "points", value = {15}},{type = "stone", value = {41048, 8}},{type = "item", value = {40407, 15}}}},
	    [91] = {required = 40000, outfit = {type = 263}, name = "Crystal Spider ", level = {4000, 50000}, premium = false, monsters = {"crystal spider"}, rewards = {{type = "lvl", value = {4}},{type = "points", value = {15}},{type = "stone", value = {41048, 8}},{type = "item", value = {40407, 15}}}},
	    [92] = {required = 60000, outfit = {type = 264}, name = "Barbarian", level = {4000, 50000}, premium = false, isBoss = "Blizzard", monsters = {"barbarian bloodwalker", "barbarian headsplitter", "barbarian brutetamer"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "storage", value = {350220, 1}},{type = "stone", value = {41048, 1}},{type = "item", value = {40407, 1}}}},
	    [93] = {required = 60000, outfit = {type = 1365}, name = "Thal", level = {5000, 50000}, premium = false, monsters = {"thal"}, rewards = {{type = "lvl", value = {5}},{type = "points", value = {20}},{type = "stone", value = {41048, 10}},{type = "item", value = {40407, 15}}}},
	    [94] = {required = 60000, outfit = {type = 980}, name = "Vyrm", level = {5000, 50000}, premium = false, monsters = {"vyrm"}, rewards = {{type = "lvl", value = {5}},{type = "points", value = {20}},{type = "stone", value = {41048, 5}},{type = "item", value = {40407, 10}}}},
	    [95] = {required = 60000, outfit = {type = 931}, name = "Facetis", level = {5000, 50000}, premium = false, monsters = {"facetis"}, rewards = {{type = "lvl", value = {5}},{type = "points", value = {20}},{type = "stone", value = {41048, 10}},{type = "item", value = {40407, 15}}}},
	    [96] = {required = 80000, outfit = {type = 875}, name = "Silicron", level = {5000, 50000}, premium = false, isBoss = "Glaciel", monsters = {"silicron"}, rewards = {{type = "lvl", value = {1}},{type = "points", value = {1}},{type = "stone", value = {41048, 1}},{type = "storage", value = {350222, 1}},{type = "item", value = {40407, 1}}}},
	 }  
  
tasksByPlayer = 1
repeatTimes = 3
function getPlayerRank(cid)
	return (getPlayerStorageValue(cid, POINTSSTORAGE) >= 100 and RANK_ELITEHUNTER or getPlayerStorageValue(cid, POINTSSTORAGE) >= 70 and RANK_TROPHYHUNTER or getPlayerStorageValue(cid, POINTSSTORAGE) >= 40 and RANK_BIGGAMEHUNTER or getPlayerStorageValue(cid, POINTSSTORAGE) >= 20 and RANK_RANGER or getPlayerStorageValue(cid, POINTSSTORAGE) >= 10 and RANK_HUNTSMAN or RANK_NONE)
end

function getTaskByName(name, table)
	local t = (table and table or tasks)
	for k, v in pairs(t) do
		if v.name then
			if v.name:lower() == name:lower() then
				return k
			end
		else
			if v.raceName:lower() == name:lower() then
				return k
			end
		end
	end
	return false
end

function getTasksByPlayer(cid)
	local canmake = {}
	local able = {}
	for k, v in pairs(tasks) do
		if getCreatureStorage(cid, QUESTSTORAGE_BASE + k) < 1 and (getCreatureStorage(cid, REPEATSTORAGE_BASE + k) < repeatTimes or v.isBoss) then
			able[k] = true
			if getPlayerLevel(cid) < v.level[1] or getPlayerLevel(cid) > v.level[2] then
				able[k] = false

				--doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "message", data = "Sorry, this task needs atleast ".. v.level[1] .. " level and maximum ".. v.level[2] ..", come back stronger."}))
			end
			if v.storage and getCreatureStorage(cid, v.storage[1]) < v.storage[2] then
				able[k] = false
			end
			
			if v.rank then
				if getPlayerRank(cid) < v.rank then
					able[k] = false
			--doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "message", data = "Sorry, this task needs ".. ranks[v.rank] .. " task rank."}))
				end
			end
			
			if v.premium then
				if not isPremium(cid) then
					able[k] = false
			--doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "message", data = "Sorry, but you need premium for this task."}))

				end
			end
			
			if able[k] then
				table.insert(canmake, k)
			end
		end
	end
	return canmake
end

function GetTaskstats(cid, name, table)
	local ret = ""
	local v = ""
	local id = 0
	local t = (table and table or tasks)
	for k, i in pairs(t) do
		if i.name then
			if i.name:lower() == name:lower() then
				v = i
				id = k
				break
			end
		else
			if i.raceName:lower() == name:lower() then
				v = i
				id = k
				break
			end
		end
	end
	
	if getCreatureStorage(cid, KILLSSTORAGE_BASE + id) >= 1 and getCreatureStorage(cid, KILLSSTORAGE_BASE +  id) < v.required then ret = "started" end
	if getCreatureStorage(cid, KILLSSTORAGE_BASE + id) >= v.required then ret = "reward" end
	if getCreatureStorage(cid, KILLSSTORAGE_BASE + id) <= 0 then  ret = "free" end
	return ret
end

function canStartTask(cid, name, table)
	local v = ""
	local id = 0
	local t = (table and table or tasks)
	for k, i in pairs(t) do
		if i.name then
			if i.name:lower() == name:lower() then
				v = i
				id = k
				break
			end
		else
			if i.raceName:lower() == name:lower() then
				v = i
				id = k
				break
			end
		end
	end
	if v == "" then
		return false
	end
	if getCreatureStorage(cid, QUESTSTORAGE_BASE + id) > 0 then
		return false
	end
	if (getCreatureStorage(cid, REPEATSTORAGE_BASE +  id) >= repeatTimes and not v.isBoss) then
		return false
	end
	if getPlayerLevel(cid) >= v.level[1] and getPlayerLevel(cid) <= v.level[2] then
		if v.premium then
			if isPremium(cid) then
				if v.rank then
					if getPlayerRank(cid) >= v.rank then
						if v.storage then 
							if getCreatureStorage(cid, v.storage[1]) >= v.storage[2] then
								return true
							end
						else
							return true
						end
					end
				else
					return true
				end
			end
		else
			return true
		end
	end
	return false
end

function getPlayerStartedTasksOld(cid)

	local tmp = {}
	for k, v in pairs(tasks) do
		if getCreatureStorage(cid, QUESTSTORAGE_BASE + k) > 0 and getCreatureStorage(cid, QUESTSTORAGE_BASE + k) < 2 then
			doPlayerSetStorageValue(cid, k)
			return k
		end
	end
	return 0
end

function getPlayerStartedTasks(cid)
	local value = getPlayerStorageValue(cid, startedTaskStorage)
	if value == 0 or value == -1 then
		value = getPlayerStartedTasksOld(cid)
	end
	return value
end

function isSummon(cid)
	return getCreatureMaster(cid) ~= cid or false
end

function getMonsterInfo(cid, data)
  local monsterInfoTable = {}
  local expRewardCall = 0
  local pointRewardCall = 0
  local itemsReward = {}
  local stonesReward = {}
      for _, tasksLists in ipairs(tasks) do
		if data:lower() == tasksLists.name:lower() then
         for _, reward in ipairs(tasksLists.rewards) do
			if isInArray({REWARD_EXP, "exp", "experience"}, reward.type:lower()) then
                expRewardCall = reward.value[1]
              elseif isInArray({REWARD_LEVEL, "lvl", "level"}, reward.type:lower()) then
                expRewardCall = reward.value[1]
              elseif isInArray({REWARD_POINT, "points"}, reward.type:lower()) then
				pointRewardCall = reward.value[1]
              elseif isInArray({REWARD_ITEM, "item", "items", "object"}, reward.type:lower()) then
				itemsReward = {{getItemInfo(reward.value[1]).clientId, reward.value[2]}}
			elseif isInArray({REWARD_STONE, "stone", "stones", "object"}, reward.type:lower()) then
				stonesReward = {{getItemInfo(reward.value[1]).clientId, reward.value[2]}}
              end
		  end
		 end
	  end
  for i, monsterData in ipairs(tasks) do
    if data:lower() == monsterData.name:lower() then
      table.insert(monsterInfoTable, {
        repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + i),
        killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + i),
        required = monsterData.required,
        monsters = monsterData.monsters,
        points = pointRewardCall,
        items = itemsReward,
        stones = stonesReward,
        bossName = type(monsterData.isBoss) == 'string' and monsterData.isBoss or "",
        name = monsterData.name,
        expReward = expRewardCall,
        outfit = monsterData.outfit
      })
    end
  end
  return monsterInfoTable
end

function refreshTracker(cid)
  local monsterInfoTable = {}
  local id = getPlayerStartedTasks(cid)
  if id <= 0 then
	return true
  end
  local monsterData = tasks[id]
        table.insert(monsterInfoTable, {
          currentKills = getCreatureStorage(cid, KILLSSTORAGE_BASE + id),
          required = monsterData.required,
          name = monsterData.name,
          outfitid = monsterData.outfit
        })
  return monsterInfoTable
end

function openTaskModule(cid)
	local monsterInfoTable = {}
	for i, monsterData in ipairs(tasks) do
		local checkRep = getCreatureStorage(cid, REPEATSTORAGE_BASE + i)
		if ((checkRep < repeatTimes) or type(monsterData.isBoss) == 'string') then
			if getPlayerLevel(cid) >= monsterData.level[1] and getPlayerLevel(cid) < monsterData.level[2] then
			table.insert(monsterInfoTable, {
				repeated = checkRep,
				killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + i),
				name = monsterData.name,
				outfit = monsterData.outfit
			})
			end
		end
	end
  return monsterInfoTable
end
