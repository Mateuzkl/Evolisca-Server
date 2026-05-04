local BOOST_SYSTEM_MONSTER_NAME_STORAGE = 17571
local BOOST_SYSTEM_LOOT_BONUS_STORAGE = 17572
local BOOST_SYSTEM_EXP_BONUS_STORAGE = 17573

-- position of the "monster", in the monster room
local monsterPosition = {x=851, y=958, z=7}
-- position of the phrase "boost", in the showcase room
local lootBoostPosition = {x=851, y=957, z=7}
-- position of the phrase "Exp", in the showcase room
local expBoostPosition = {x=851, y=959, z=7}

string.upperAllFirst = string.upperAllFirst or function (str)
	return string.gsub(' ' .. str, '%W%l', string.upper):sub(2)
end

local levelBrackets = {
	[8] = {"Demon Skeleton", "Dragon", "Bog Raider", "Tortoise", "Wailing Widow"},
	[200] = {"Sea Serpent", "Hero", "Dragon Lord", "Hydra", "Serpent Spawn", "Medusa", "Necromancer", "Frost Dragon", "Fury", "Warlock", "Banshee", "Hellspawn", "Diamond Servant", "Golden Servant", "Dark Magician", "Infernalist"},
	[600] = {"Elf Arcanist", "Elf Scout", "Elder Wyrm", "Orclops Ravager", "Jungle Beasts", "Royal Man", "Nightmare", "Draken Elite", "Ghastly Dragon", "Undead Dragon", "Behemoth", "Grove Keeper", "Lizard Chosen", "Quara Hydromancer", "Grim Reaper", "Alptramun", "Tundra Troll", "Golden Lord", "Lich", "Crawler", "Spitter", "Waspoid", "Hellfire Fighter", "Lizard Snakecharmer", "Lizard Sentinel"},
	[1200] = {"Hideous Fungus", "Humongous Fungus", "Elder Bonelord", "Mercenary", "Cursed Ape", "Braindeath", "Malofur Mangrinder", "Ogre Sage", "Plaguesmith", "Ironhook Corsair", "Captain Bloodbeard", "Scourgejaw", "Stormy Seadevil", "Elite Spider", "Vexclaw", "Rahemos", "Nightstalker", "Defiler", "Azure Dragon", "Demon"},
	[1800] = {"War Golem", "Destroyer", "Deepling Warrior", "Dark Sorcerer", "Little Devil", "Frazzlemaw", "Silencer", "Guzzlemaw", "Mutated Visco", "Lost Soul", "Acid Hydra"},
	[2500] = {"Seacrest Serpent", "Twisted Shaper", "Metal Gargoyle", "Choking Fear", "Retching Horror", "Feversleep", "Sight Of Surrender", "Ice Lich", "Shenlong", "Kroazur", "Draken Warmaster", "Jungle Warrior", "Bragrumol", "Black Vixen", "Rotten Golem"},
	[3500] = {"Rorc", "Boogy", "Kollos", "Spiky Carnivor", "Shadow Pupil", "Crystal Spider", "Barbarian Headsplitter", "Barbarian Brutetamer", "Barbarian Bloodwalker"},
	[4500] = {"Polar Bear", "Chakoya Tribewarden", "Thal", "Facetis", "Silicron"},
}

local function getHighestPlayerLevelFromDB()
	local query = db.getResult("SELECT `level` FROM `players` WHERE `group_id` < 4 ORDER BY `level` DESC LIMIT 1;")
	if query:getID() ~= -1 then
		local level = query:getDataInt("level")
		query:free()
		return level
	end
	return 8
end


local function getBracketLevel(randomLevel)
	local selected = 8
	for level, _ in pairs(levelBrackets) do
		if randomLevel >= level and level > selected then
			selected = level
		end
	end
	return selected
end

function onStartup()
	local topLevel = getHighestPlayerLevelFromDB()
	local randomLevel = math.random(8, topLevel)
	print("[MonsterBoost] Highest player level: " .. topLevel)
print("[MonsterBoost] Random level selected: " .. randomLevel)
	local bracketLevel = getBracketLevel(randomLevel)
	local monsterList = levelBrackets[bracketLevel]
	if not monsterList then return true end

	local monsterToday = monsterList[math.random(#monsterList)]
	local func = db.query or db.executeQuery
	local lootBoost = math.random(10, 30)
	local expBoost = math.random(10, 40)
	doSetStorage(BOOST_SYSTEM_MONSTER_NAME_STORAGE, monsterToday:lower())
	doSetStorage(BOOST_SYSTEM_LOOT_BONUS_STORAGE, lootBoost)
	doSetStorage(BOOST_SYSTEM_EXP_BONUS_STORAGE, expBoost)
	local monsterType = getMonsterInfo(monsterToday)
	local outfit = 0
	if monsterToday then
		outfit = monsterType.outfit.lookType
	end
	addEvent(function(name, exp, loot) setBoostInfo(name, exp, loot) end, 3000, monsterToday, expBoost, lootBoost)
	func("DELETE FROM monster_boost where 1;")
	func("INSERT INTO monster_boost (monster, loot, exp, outfit) VALUES ('"..monsterToday.."', '"..getStorage(BOOST_SYSTEM_LOOT_BONUS_STORAGE).."', '"..getStorage(BOOST_SYSTEM_EXP_BONUS_STORAGE).."', outfit)")
	return true
end


function onThink()
	local monsterName = getStorage(BOOST_SYSTEM_MONSTER_NAME_STORAGE)
	if monsterName == EMPTY_STORAGE then 
		return true
	end

	local creature = getTopCreature(monsterPosition)
	if not creature or creature.uid == 0 then 
		local getMonster = doCreateMonster(monsterName, monsterPosition, false, true)
		doCreatureSetLookDirection(getMonster, EAST)
	elseif getCreatureName(creature.uid):lower() ~= monsterName then
		doRemoveCreature(creature.uid)
		local getMonster = doCreateMonster(monsterName, monsterPosition, false, true)
		doCreatureSetLookDirection(getMonster, EAST)
	end

	--doSendAnimatedText(monsterPosition, string.upperAllFirst(monsterName), COLOR_LIGHTBLUE)
	doSendAnimatedText(lootBoostPosition, "Loot +" .. getStorage(BOOST_SYSTEM_LOOT_BONUS_STORAGE) .. "%", 194)
	doSendAnimatedText(expBoostPosition, "Exp +" .. getStorage(BOOST_SYSTEM_EXP_BONUS_STORAGE) .. "%", 194)

	return true
end