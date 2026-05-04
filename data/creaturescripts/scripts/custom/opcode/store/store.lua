function onExtendedOpcode(cid, opcode, buffer)
  local Store_Opcode = 52
  if opcode == Store_Opcode then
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

    local Global_Exp_Time = math.max(getStorage(GlobalStorageKeys.world_exp_storage) - os.time(), 0)
    local Global_Loot_Time = math.max(getStorage(GlobalStorageKeys.world_loot_storage)- os.time(), 0)
    local Global_Skulled_Time = math.max(getStorage(GlobalStorageKeys.skulled_monster_time)- os.time(), 0)
    local Global_Box_Time = math.max(getStorage(GlobalStorageKeys.box_monster_time)- os.time(), 0)
    local Global_Orb_Time = math.max(getStorage(GlobalStorageKeys.orb_monster_time)- os.time(), 0)
    local Global_Task_Time = math.max(getStorage(GlobalStorageKeys.world_task_storage)- os.time(), 0)

    local store_premium = {
      {name = "5 Premium Days", price = 100, image = "30days", description = "Premium Benefits:\nAccess to premium hunting grounds, Five additional slots in the autoloot system, 50% extra experience gain with green stamina and A 20% bonus to loot drop rates with green stamina."},
      {name = "10 Premium Days", price = 180, image = "90days", description = "Premium Benefits:\nAccess to premium hunting grounds, Five additional slots in the autoloot system, 50% extra experience gain with green stamina and A 20% bonus to loot drop rates with green stamina."},
      {name = "30 Premium Days", price = 500, image = "180days", description = "Premium Benefits:\nAccess to premium hunting grounds, Five additional slots in the autoloot system, 50% extra experience gain with green stamina and A 20% bonus to loot drop rates with green stamina."},
      {name = "90 Premium Days", price = 1300, image = "360days", description = "Premium Benefits:\nAccess to premium hunting grounds, Five additional slots in the autoloot system, 50% extra experience gain with green stamina and A 20% bonus to loot drop rates with green stamina."},
      {name = "360 Premium Days", price = 1800, image = "season", description = "Premium Benefits:\nAccess to premium hunting grounds, Five additional slots in the autoloot system, 50% extra experience gain with green stamina and A 20% bonus to loot drop rates with green stamina."},
      {name = "30 Premium Days Scroll", itemid = 14758, price = 500, description = "Premium Benefits:\nAccess to premium hunting grounds, Five additional slots in the autoloot system, 50% extra experience gain with green stamina and A 20% bonus to loot drop rates with green stamina."},
      {name = "Golden Account Scroll", itemid = 23681, price = 1000, description = "Golden account for 30 days. During this time, all of your characters will receive the following benefits: +15% experience gain, +1 daily dungeon entry, a 10% discount at the Malak NPC and 20% bonus price when sell with scepter and 10% from flam."}
    }
--********************************************************************************************************
--********************************************************************************************************
local store_boosts = {
  --{name = "Exp Potion", itemid = 36077, price = 600, description = "Boost your experience rate by 50% for 1 hour."},
  --{name = "Loot Potion", itemid = 36078, price = 600, description = "Boost your loot rate by 100% for 1 hour."},
  {name = "Global Exp Boost", price = 1500, image = "global_exp", locked = false, prem = true, description = "Unlocks a Global Experience Boost, providing the gameworld with a +100% experience rate bonus for 1 hours."},
  {name = "Global Loot Boost", price = 1000, image = "global_loot", locked = false, prem = true, description = "Unlocks a Global Loot Boost, providing the gameworld with a +100% Loot rate bonus for 1 hours."},
  {name = "Global Monster's Chest Boost", price = 750, image = "global_chests", locked = false, prem = true, description = "Unlocks a Global Monster's Chest, providing the gameworld with a +25% Monster's Chest bonus for 1 hours."},
  {name = "Global Skulled Monsters Boost", price = 750, image = "global_skulled_monsters", locked = false, prem = true, description = "Unlocks a Global Skulled Monsters, providing the gameworld with a +25% Skulled Monsters bonus for 1 hours."}, 
  {name = "Global Buff Orbs Boost", price = 750, image = "global_orbsOrEffects", locked = false, prem = true, description = "Unlocks a Global Buff Orbs, providing the gameworld with a +25% Buff Orbs bonus for 1 hours."},
  {name = "Global Tasks Boost", price = 750, image = "global_task_boost", locked = false, prem = true, description = "Unlocks a Global task kills, providing the gameworld with a double task kills for 1 hours."}
}
--********************************************************************************************************
--********************************************************************************************************
local store_items = {
  {name = "Rich Helmet", itemid = 35973, price = 750, description = "Arm:16, melee fighting +2, distance fighting +2, magic level +2, max health +3%, max mana +3%."},
  {name = "Rich Armor", itemid = 35974, price = 750, description = "Arm:180, critical hit chance:+4%, critical damage: +4%, life leech amount: +2%, protection energy +4%, ice +4%."},
  {name = "Rich Legs", itemid = 35975, price = 750, description = "Arm:90, damage increase: +2%, mana leech amount: +2%."},
  {name = "Rich Boots", itemid = 35976, price = 750, description = "Arm:13, MP +180/1sec, HP +180/1sec, speed +10."},
  {name = "Rich Shield", itemid = 35977, price = 750, description = "Def:400, extra weapon attack: +5, shielding +3, max health +2%, protection physical +3%, ice +4%."},
  {name = "Rich Spellbook", itemid = 14769, price = 750, description = "Def:300, extra weapon attack: +10, magic level +3, max mana +2%."},
  {name = "Rich Amulet", itemid = 36013, price = 750, description = "MP +150/1sec, HP +150/1sec."},
  {name = "Rich Ring", itemid = 32621, price = 750, description = "extra weapon attack: +5, MP +85/1sec, HP +85/1sec, speed +10."},
  {name = "Rich Bag (ammo slot)", itemid = 34109,  price = 750, description = "protection energy: +2%,protection earth: +2%,protection fire: +2%,protection ice: +2%,protection holy: +2%,protection death: +2%."},
  {name = "Rich Doll (charm)", itemid = 36336,  price = 750, description = "extra weapon attack: +10, melee fighting +2, distance fighting +2, magic level +2, max health +2%, max mana +2%."},
  {name = "Rich Sword", itemid = 35978, price = 750, description = "Atk:150, Def:40, damage reduction: +2%, extra weapon attack: +5, melee fighting +5.\n Voc: knights."},
  {name = "Rich Wand", itemid = 35981, price = 750, description = "Atk: 170, critical hit chance:+2%, attack speed: +4%, extra weapon attack: +5, magic level +3.\n Voc: sorcerers and druids."},
  {name = "Rich Crossbow", itemid = 36004, price = 750, description = "Atk:190, critical hit chance:+5%, attack speed: +4%, extra weapon attack: +5, distance fighting +6.\n Voc: paladins."}
}
--********************************************************************************************************
--********************************************************************************************************
local store_extras = {
  {name = "Evolisca Mana Rune", itemid = 36085, price = 2000, description = "This rune is the same as a normal rune and potions but infinite."},
  {name = "Evolisca Healing Rune", itemid = 36082, price = 2000, description = "This rune is the same as a normal rune and potions but infinite."},
  {name = "Evolisca Spirit Rune", itemid = 36083, price = 2000, description = "This rune is the same as a normal rune and potions but infinite."},
  {name = "Roulette Token", itemid = 41258, price = 300, description = "Use this Gem at roulette to try your luck."},
  {name = "Alchemist's Scepter", itemid = 36090, price = 1000, description = "A single touch of this scepter can transmute items into pure gold with better price than default seller.\nYou can sell all shop equipment for star coins."},
  {name = "Task Device", itemid = 36337, price = 1000, description = "This device allows you to bring up the task and prey task window anywhere in the game."},
  {name = "Extra Autoloot Slot", itemid = 38498, price = 700, description = "These items provide an additional 10 extra autoloot slots. You can use each of these items only once."},
  {name = "World Map", itemid = 36313, price = 1000, description = "These items can take you to three different locations: the Temple, the Task NPC, and the quests room."},
  {name = "Task Points Doll", itemid = 38179, price = 800, description = "These items will give you 2 permissions for your bosses of choice in the boss task system."},
  {name = "Vocation Change Paper", itemid = 2813, price = 3000, description = "It will change your vocation to a new vocation. Just write the new vocation inside the command. It can be used for level 1000+ and can be used only twice."},
  {name = "Spawn Parchment", itemid = 12540, price = 2000, description = "By using this Parchment, you can create a spawn ground of your own for one hour. Please note that it can only be used once every 6 hours level to use 1200."},
  {name = "Rename Trophy", itemid = 9538, price = 800, description = "This trophy gives you an advantage to change your character name."},
  {name = "Super Upgrade Stone", itemid = 36084, price = 100, description = "It can be used on your item to upgrade it with 10% extra success rate."},
  {name = "Remove Upgraded Stone", itemid = 36079, price = 100, description = "It can be used on your item to remove all of its upgrade levels and will give you upgrade stones equal to its upgrade levels."},
  {name = "Remove Immune Stone", itemid = 36412, price = 80, description = "These items can remove immunity from your necklace and return an Immunity Stone."},
  {name = "Custom Magic Wall", itemid = 40945, price = 1000, description = "Use These item to unlock magic wall customization list."},
  {name = "Remove Craft Stone", itemid = 8822, price = 1500, description = "Using this orb on your item will remove all of its craft stones."},
  {name = "Vial With a Skull Remove", itemid = 32584, price = 1500, description = "This vial works only if you have a red or black skull and will also remove frags.\nYou can use the vial if you are out of battle."},
  {name = "Stamina Refiller", itemid = 22120, price = 400, description = "These items will refill your stamina to its full capacity."},
  {name = "Mooh'tah Plate", itemid = 21166, price = 500, description = "You see a mooh'tah plate (Arm:12).\nIt weighs 125.00 oz.\nIt possesses magical energy that can effectively block 97% of the damage inflicted by [Dawn Strayer - Little Devil] monsters."},
  {name = "Silver Token", itemid = 22516, price = 500, description = "this token will restore 1 charge to your dungeon."}
}
--********************************************************************************************************
--********************************************************************************************************
local store_outfits = {
  {name = "Golden", outfitId = 1210, price = 1200},
  {name = "Black Outfit", outfitId = 1394, price = 1200},
  {name = "Soil Guardian", outfitId = 516, price = 500},
  {name = "Glooth Engineer", outfitId = 610, price = 500},
  {name = "Rune Master", outfitId = 1384, price = 500},
  {name = "Conjurer", outfitId = 634, price = 500},
  {name = "Rascoohan", outfitId = 1371, price = 500},
  {name = "Merry Garb", outfitId = 1382, price = 500},
  {name = "Ranger", outfitId = 684, price = 500},
  {name = "Death Herald", outfitId = 667, price = 500},
  {name = "Dream Warden", outfitId = 577, price = 500},
  {name = "Dragon Slayer", outfitId = 1288, price = 500},
  {name = "Lupine Warden", outfitId = 899, price = 500},
  {name = "Entrepreneur", outfitId = 472, price = 500}, 
  {name = "Demon", outfitId = 541, price = 500},
  {name = "Void Master", outfitId = 1202, price = 500},
  {name = "Siege Master", outfitId = 1050, price = 500},
  {name = "Philosopher", outfitId = 873, price = 500},
  {name = "Chaos Acolyte", outfitId = 665, price = 500},
  {name = "Arbalester", outfitId = 1936, price = 500},
  {name = "Deepling", outfitId = 463, price = 500},
  {name = "Fencer", outfitId = 1929, price = 500},
  {name = "Percht Raider", outfitId = 1927, price = 500},
  {name = "Makeshift Warrior", outfitId = 1923, price = 500},
  {name = "Formal Dress", outfitId = 1931, price = 500},
  {name = "Dragon Knight", outfitId = 1938, price = 500},
  {name = "Ancient Aucar", outfitId = 2144, price = 500},
  {name = "Trophy Hunter", outfitId = 957, price = 500},
  {name = "Ceremonial Garb", outfitId = 695, price = 500},
  {name = "Arena Champion", outfitId = 884, price = 500},
  {name = "Insectoid", outfitId = 465, price = 500},
  {name = "Rift Warrior", outfitId = 846, price = 500},
  {name = "Seaweaver", outfitId = 733, price = 500},
  {name = "Elementalist", outfitId = 432, price = 500},
  {name = "Afflicted", outfitId = 430, price = 500},
  {name = "Crystal Warlord", outfitId = 512, price = 500},
  {name = "Trailblazer", outfitId = 1292, price = 500},
  {name = "Fire-Fighter", outfitId = 2002, price = 500}
}

local store_retro = {
 {name = "Retro Citizen", outfitId = 974, price = 1000},
 {name = "Retro Hunter", outfitId = 972, price = 1000},
 {name = "Retro Mage", outfitId = 968, price = 1000},
 {name = "Retro Knight", outfitId = 970, price = 1000},
 {name = "Retro Noble", outfitId = 966, price = 1000},
 {name = "Retro Summoner", outfitId = 964, price = 1000},
 {name = "Retro Warrior", outfitId = 962, price = 1000}
}
--********************************************************************************************************
--********************************************************************************************************
local store_mounts = {
  {name = "Carpacosaurus", outfitId = 622, price = 500},
  {name = "Death Crawler", outfitId = 624, price = 500},
  {name = "Azudocus", outfitId = 621, price = 500},
  {name = "Flamesteed", outfitId = 626, price = 500},
  {name = "Jade Lion", outfitId = 627, price = 500},
  {name = "Jade Pincer", outfitId = 628, price = 500},
  {name = "Winter King", outfitId = 631, price = 500},
  {name = "Doombringer", outfitId = 644, price = 500},
  {name = "Tundra Rambler", outfitId = 672, price = 500},
  {name = "Magic Carpet", outfitId = 689, price = 500},
  {name = "Floating Kashmir", outfitId = 690, price = 500},
  {name = "Sea Devil", outfitId = 734, price = 500},
  {name = "Highland Yak", outfitId = 673, price = 500},
  {name = "Sparkion", outfitId = 883, price = 500},
  {name = "Glacier Vagabond", outfitId = 674, price = 500},
  {name = "Flying Divan", outfitId = 688, price = 500},
  {name = "Void Watcher", outfitId = 1389, price = 500},
  {name = "Rune Watcher", outfitId = 1390, price = 500},
  {name = "Neon Sparkid", outfitId = 889, price = 500},
  {name = "Rift Watcher", outfitId = 1391, price = 500},
  {name = "Ivory Fang", outfitId = 901, price = 500},
  {name = "Shadow Claw", outfitId = 902, price = 500},
  {name = "Snow Pelt", outfitId = 903, price = 500},
  {name = "Haze", outfitId = 1269, price = 500},
  {name = "Siegebreaker", outfitId = 649, price = 500},
  {name = "Poisonbane", outfitId = 650, price = 500},
  {name = "Mutated Abomination", outfitId = 1924, price = 500},
  {name = "Mystic Raven", outfitId = 1912, price = 500},
  {name = "Foxmouse", outfitId = 2133, price = 500},
  {name = "Boisterous Bull", outfitId = 2127, price = 500},
  {name = "Jousting Horse", outfitId = 1921, price = 1000},
  {name = "Cerberus Champion", outfitId = 1209, price = 1000},
  {name = "Glacier Wyrm", outfitId = 2310, price = 1000},
  {name = "Bog Tyrant", outfitId = 2311, price = 1000},
  {name = "Crimson Fang", outfitId = 2312, price = 1000}
}

local footprints = {
    {name = "Rainbow", outfitId = 2146, footPrintId = 440, price = 1500},
    {name = "Blue", outfitId = 2340, footPrintId = 500, price = 1500},
    {name = "Green", outfitId = 2341, footPrintId = 504, price = 1500},
    {name = "Yellow", outfitId = 2342, footPrintId = 508, price = 1500},
    {name = "Purple", outfitId = 2343, footPrintId = 512, price = 1500},
    {name = "Golden", outfitId = 2361, footPrintId = 521, price = 1500},
    {name = "Red", outfitId = 2364, footPrintId = 525, price = 1500}
}

function GetFootPrintId(cid)
  local ret = 0
  local setname = data.item
  if(setname == "Rainbow") then ret = 440 elseif(setname == "Blue") then ret = 500
  elseif(setname == "Green") then ret = 504 elseif(setname == "Yellow") then ret = 508
  elseif(setname == "Purple") then ret = 512 elseif(setname == "Golden") then ret = 521
  elseif(setname == "Red") then ret = 525
  end
  return ret
end

--********************************************************************************************************
--********************************************************************************************************
local store_wings = {
  {name = "Ember Wings", wingsid = 1421, price = 800},
  {name = "Space Wings", wingsid = 1647, price = 800},
  {name = "Demonic Skull Wings", wingsid = 1462, price = 800},
  {name = "Spotted Wings", wingsid = 1571, price = 800},
  {name = "Fires Embrace Wings", wingsid = 1448, price = 800},
  {name = "Smokey Clouds Wings", wingsid = 1449, price = 800},
  {name = "Skeletal Wings", wingsid = 1570, price = 800},
  {name = "Archangel Wings", wingsid = 1579, price = 800},
  {name = "Shadow Hands Wings", wingsid = 1454, price = 800},
  {name = "Boned Dragon Wings", wingsid = 1563, price = 800},
  {name = "Feathered Wings", wingsid = 1562, price = 800},
  {name = "Charged Wings", wingsid = 1555, price = 800},
  {name = "Feather Tipped Fairy Wings", wingsid = 1566, price = 800},
  {name = "Blood Horns Wings", wingsid = 1474, price = 800},
  {name = "Enchanted Twig Wings", wingsid = 1472, price = 800},
  {name = "Hellcore Wings", wingsid = 1511, price = 800},
  {name = "Ancient Wings", wingsid = 1525, price = 800},
  {name = "Magma Wings", wingsid = 1500, price = 800},
  {name = "Butterfly Wings", wingsid = 1512, price = 800},
  {name = "Golden Wings", wingsid = 1540, price = 800},
  {name = "Menelaus blue Wings", wingsid = 1522, price = 1000},
  {name = "Chocolate Wings", wingsid = 1523, price = 1000}
}
--********************************************************************************************************
--********************************************************************************************************
local store_aura = {
  {name = "Blood Circle", auraid = 1422, price = 800},
  {name = "Shadow Minions", auraid = 1423, price = 800},
  {name = "Rising Blood Skulls", auraid = 1433, price = 800},
  {name = "Blood Pool", auraid = 1440, price = 800},
  {name = "Fierce Aura", auraid = 1479, price = 800},
  {name = "Water Droplets", auraid = 1572, price = 800},
  {name = "Death Ring", auraid = 1578, price = 800},
  {name = "Energy Aura", auraid = 1591, price = 800},
  {name = "Evil Aura", auraid = 1568, price = 800},
  {name = "Angel's Crown Aura", auraid = 1574, price = 800},
  {name = "Fierce Stars Aura", auraid = 1486, price = 800},
  {name = "Fire Circle", auraid = 1487, price = 800},
  {name = "Orbs Circle", auraid = 1533, price = 800},
  {name = "Spiritual Energy", auraid = 1538, price = 800},
  {name = "Blue Aurora", auraid = 1529, price = 800},
  {name = "Blue Orbs", auraid = 1580, price = 800},
  {name = "Obliterating Aura", auraid = 1623, price = 800},
  {name = "Fire Bender", auraid = 1425, price = 800},
  {name = "Sacred Aura", auraid = 1483, price = 800},
  {name = "Soulfire Aura", auraid = 1484, price = 800},
  {name = "Courage Aura", auraid = 1485, price = 800},
  {name = "White Flash", auraid = 1435, price = 800},
  {name = "Hydrogen", auraid = 1438, price = 800},
  {name = "Shine Effect", auraid = 1437, price = 800},
  {name = "Pollution Aura", auraid = 1429, price = 800},
  {name = "Orbs Aura", auraid = 1561, price = 1000},
  {name = "Floating Aura", auraid = 1427, price = 1000}
}
--********************************************************************************************************
--********************************************************************************************************
local store_shaders = {
  {name = "White Rage", shaderName = "White Rage", price = 1000},
  {name = "Green Rage", shaderName = "Green Rage", price = 1000},
  {name = "Red Rage", shaderName = "Red Rage", price = 1000},
  {name = "Black Rage", shaderName = "Black Rage", price = 1000},
  {name = "sun", shaderName = "sun", price = 1000},
  {name = "cosmos", shaderName = "cosmos", price = 1000},
  {name = "blood", shaderName = "blood", price = 1000},
  {name = "Night", shaderName = "Night", price = 1000},
  {name = "Blue Galaxy", shaderName  = "Blue Galaxy", price = 1000},
  {name = "Retro", shaderName ="Retro", price = 1000},
  {name = "Galaxy Colors", shaderName ="Galaxy Colors", price = 1000},
  {name = "Shimmering", shaderName ="Shimmering", price = 1000},
  {name = "Drunk", shaderName ="Drunk", price = 1000},
  {name = "stars", shaderName ="stars", price = 1000},
  {name = "gold", shaderName ="gold", price = 1000},
  {name = "rainbow", shaderName ="rainbow", price = 1000},
  {name = "static", shaderName ="static", price = 1000},
  {name = "purplesky", shaderName ="purplesky", price = 1000},
  {name = "camouflage", shaderName ="camouflage", price = 1000},
  {name = "ice", shaderName ="ice", price = 1000},
  {name = "purpleneon", shaderName ="purpleneon", price = 1000},
  {name = "glitch", shaderName ="glitch", price = 1000},
  {name = "Galaxy", shaderName ="Galaxy", price = 1000},
  {name = "Circle Shine", shaderName ="Circle Shine", price = 1000},
  {name = "Flaming", shaderName ="Flaming", price = 1000},
  {name = "Energizer", shaderName ="Energizer", price = 1000},
  {name = "Dortmond", shaderName ="Dortmond", price = 1000},
  {name = "Dark Energy", shaderName ="Dark Energy", price = 1500},
  {name = "Vampiric Energy", shaderName ="Vampiric Energy", price = 1500},
  {name = "Electric Phantom", shaderName ="Electric Phantom", price = 1500},
  {name = "Vampiric", shaderName ="Vampiric", price = 1500},
  {name = "Enterprise", shaderName ="Enterprise", price = 1500},
  {name = "Grape Ozeus", shaderName ="Grape Ozeus", price = 1500},
  {name = "Confused", shaderName ="Confused", price = 1500}
}
--********************************************************************************************************
--********************************************************************************************************

local store_birds = {
  {name = "Spectre", birdId = 1946, price = 1000},
  {name = "Esabon", birdId = 1947, price = 1000},
  {name = "Green Bat", birdId = 2114, price = 1000},
  {name = "Ynremr", birdId = 2090, price = 1000},
  {name = "Bast", birdId = 2091, price = 1000},
  {name = "Lorenna", birdId = 2092, price = 1000},
  {name = "Iatosr", birdId = 2097, price = 1000},
  {name = "Flamebringer", birdId = 2083, price = 1000},
  {name = "Magmortar", birdId = 2089, price = 1000}
}
--********************************************************************************************************
--********************************************************************************************************
function GetBirdsId()
  local ret = 0
  local setname = data.item
  if(setname == "Spectre") then ret = 1 elseif(setname == "Esabon") then ret = 2
  elseif(setname == "Green Bat") then ret = 3 elseif(setname == "Ynremr") then ret = 4 elseif(setname == "Bast") then ret = 5 elseif(setname == "Lorenna") then ret = 6
  elseif(setname == "Iatosr") then ret = 7 elseif(setname == "Flamebringer") then ret = 8 elseif(setname == "Magmortar") then ret = 9 
  end
  return ret
end

function GetWingsId()
  local ret = 0
  local setname = data.item
  if(setname == "Ember Wings") then ret = 1 elseif(setname == "Space Wings") then ret = 2
  elseif(setname == "Demonic Skull Wings") then ret = 3 elseif(setname == "Spotted Wings") then ret = 4 
  elseif(setname == "Fires Embrace Wings") then ret = 5 elseif(setname == "Smokey Clouds Wings") then ret = 6
  elseif(setname == "Skeletal Wings") then ret = 7 elseif(setname == "Archangel Wings") then ret = 8 
  elseif(setname == "Shadow Hands Wings") then ret = 9 elseif(setname == "Boned Dragon Wings") then ret = 10
  elseif(setname == "Feathered Wings") then ret = 11 elseif(setname == "Charged Wings") then ret = 12
  elseif(setname == "Feather Tipped Fairy Wings") then ret = 13 elseif(setname == "Blood Horns Wings") then ret = 14
  elseif(setname == "Enchanted Twig Wings") then ret = 15 elseif(setname == "Hellcore Wings") then ret = 16
  elseif(setname == "Ancient Wings") then ret = 17 elseif(setname == "Magma Wings") then ret = 18  
  elseif(setname == "Butterfly Wings") then ret = 19 elseif(setname == "Golden Wings") then ret = 26 
  elseif(setname == "Chocolate Wings") then ret = 28 elseif(setname == "Menelaus blue Wings") then ret = 27 
  end
  return ret
end

function GetAurasId()
  local ret = 0
  local setname = data.item
  if(setname == "Blood Circle") then ret = 1 elseif(setname == "Shadow Minions") then ret = 2
  elseif(setname == "Rising Blood Skulls") then ret = 3 elseif(setname == "Blood Pool") then ret = 4 
  elseif(setname == "Fierce Aura") then ret = 5 elseif(setname == "Water Droplets") then ret = 6
  elseif(setname == "Death Ring") then ret = 7 elseif(setname == "Energy Aura") then ret = 8 
  elseif(setname == "Evil Aura") then ret = 9 elseif(setname == "Angel's Crown Aura") then ret = 10
  elseif(setname == "Fierce Stars Aura") then ret = 11 elseif(setname == "Fire Circle") then ret = 12
  elseif(setname == "Orbs Circle") then ret = 13 elseif(setname == "Spiritual Energy") then ret = 14
  elseif(setname == "Blue Aurora") then ret = 15 elseif(setname == "Blue Orbs") then ret = 16
  elseif(setname == "Obliterating Aura") then ret = 17 elseif(setname == "Fire Bender") then ret = 18  
  elseif(setname == "Sacred Aura") then ret = 19 elseif(setname == "Soulfire Aura") then ret = 20 
  elseif(setname == "Courage Aura") then ret = 21 elseif(setname == "White Flash") then ret = 22
  elseif(setname == "Hydrogen") then ret = 23 elseif(setname == "Shine Effect") then ret = 24
  elseif(setname == "Pollution Aura") then ret = 25  elseif(setname == "Orbs Aura") then ret = 30 elseif(setname == "Floating Aura") then ret = 33
  end
  return ret
end

function GetShaderId()
  local ret = 0
  local setname = data.item
  if(setname == "White Rage") then ret = 1 elseif(setname == "Green Rage") then ret = 2
  elseif(setname == "Red Rage") then ret = 3 elseif(setname == "Black Rage") then ret = 4
  elseif(setname == "sun") then ret = 5 elseif(setname == "cosmos") then ret = 6
  elseif(setname == "blood") then ret = 7 elseif(setname == "Night") then ret = 8
  elseif(setname == "Blue Galaxy") then ret = 9 elseif(setname == "Retro") then ret = 10
  elseif(setname == "Galaxy Colors") then ret = 11 elseif(setname == "Shimmering") then ret = 12 elseif(setname == "Drunk") then ret = 13
  elseif(setname == "stars") then ret = 14 elseif(setname == "gold") then ret = 15 elseif(setname == "rainbow") then ret = 16
  elseif(setname == "static") then ret = 17 elseif(setname == "purplesky") then ret = 18 elseif(setname == "camouflage") then ret = 19
  elseif(setname == "ice") then ret = 20 elseif(setname == "purpleneon") then ret = 21 elseif(setname == "glitch") then ret = 22
  elseif(setname == "Galaxy") then ret = 23 elseif(setname == "Circle Shine") then ret = 24 elseif(setname == "Flaming") then ret = 25
  elseif(setname == "Charged Venom") then ret = 26 elseif(setname == "Dark Energy") then ret = 27 elseif(setname == "Vampiric Energy") then ret = 28
  elseif(setname == "Electric Phantom") then ret = 29 elseif(setname == "Vampiric") then ret = 30 elseif(setname == "Enterprise") then ret = 31
  elseif(setname == "Cinetic") then ret = 32 elseif(setname == "Grape Ozeus") then ret = 33 elseif(setname == "Confused") then ret = 34
  elseif(setname == "Dortmond") then ret = 36 elseif(setname == "Energizer") then ret = 35
  end
  return ret
end


function insertHistory(accountId, mode, description, amount)
  return db.query(string.format("INSERT INTO `store_history`(`account_id`, `mode`, `description`, `coin_amount`, `time`) VALUES (%s, %s, %s, %s, %s)", accountId, mode, db.escapeString(description), amount, os.time()))
end

function retrieveHistoryEntries(accountId)
  local entries = {}
  local resultId = db.storeQuery("SELECT * FROM `store_history` WHERE `account_id` = " .. accountId .. " ORDER BY `time` DESC LIMIT 50;")
  if resultId ~= false then
    repeat
      local entry = {
        mode = result.getDataInt(resultId, "mode"),
        description =result.getDataString (resultId, "description"),
        amount = result.getDataInt(resultId, "coin_amount"),
        date = os.date("%a %b %d %X", result.getDataInt(resultId, "time")),
      }
      table.insert(entries, entry)
    until not result.next(resultId)
    result.free(resultId)
  end
  return entries
end

function Getpremiumdaysamount()
  local ret = 0 
  local setname = data.item
  if(setname == "5 Premium Days") then ret = 5 elseif(setname == "10 Premium Days") then ret = 10 elseif(setname == "30 Premium Days") then ret = 30
  elseif(setname == "90 Premium Days") then ret = 90 elseif(setname == "360 Premium Days") then ret = 360
  end
  return ret
end

function GetOutfitstorage(cid)
  local ret = 0
  local setname = data.item
  if(setname == "Retro Mage") then ret = 19632 elseif(setname == "Retro Summoner") then ret = 19635 
  elseif(setname == "Retro Warrior") then ret = 19636 elseif(setname == "Retro Knight") then ret = 19633 
  elseif(setname == "Retro Hunter") then ret = 19631 elseif(setname == "Retro Citizen") then ret = 19630 
  elseif(setname == "Retro Noble") then ret = 19634
  end
  return ret
end


local premiumPoints = getPlayerPoints(cid)
if action == "openStore" then
    if (exhaustion.check(cid, 17109)) then
		doPlayerPopupFYI(cid, "You will be able to use the game store again in  "..exhaustion.get(cid, 17109).." seconds.")
		return true
   end
      exhaustion.set(cid, 17109, 2)
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "startUP", data = premiumPoints}))
end 

local actions = {
  {action = "Premium", opcode = Store_Opcode, data = store_premium},
  {action = "Boosts", opcode = Store_Opcode, data = store_boosts},
  {action = "Items", opcode = Store_Opcode, data = store_items},
  {action = "Extras", opcode = Store_Opcode, data = store_extras},
  {action = "Outfits", opcode = Store_Opcode, data = store_outfits},
  {action = "Retro", opcode = Store_Opcode, data = store_retro},
  {action = "Mounts", opcode = Store_Opcode, data = store_mounts},
  {action = "Wings", opcode = Store_Opcode, data = store_wings},
  {action = "Auras", opcode = Store_Opcode, data = store_aura},
  {action = "Birds", opcode = Store_Opcode, data = store_birds},
  {action = "Shaders", opcode = Store_Opcode, data = store_shaders},
  {action = "Footprints", opcode = Store_Opcode, data = footprints}
}

for _, actionData in ipairs(actions) do
  if action == actionData.action then
    doSendPlayerExtendedOpcode(cid, actionData.opcode, json.encode({action = "updateCatInfo", data = actionData.data}))
    break
  end
end

if action == "buy" then
  
  if premiumPoints < data.price then
    local message = "You don't have this amount of coins."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Premium" and string.find(data.item, "Scroll") then
    local items_id = getItemIdByName(data.item)
    local payment = premiumPoints - data.price
     local x = getAllContainerFree(cid)
  if x < 1 then
    local message = "Please make sure that you have free slots."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
    end
    if  getPlayerFreeCap(cid) < 100 then
    local message = "Please make sure that you have free capacity."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end
    setPlayerPoints(cid, payment)
    doPlayerAddItem(cid, items_id, 1)
    local message = "You have purchased "..data.item.." for "..data.price.." coins."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))

  end
  if data.catId == "Premium" and getPlayerPremiumDays(cid) > 360 and not string.find(data.item, "Scroll") then
    local message = "You can't add more than 360 premium days to your account."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Outfits" and canPlayerWearOutfitId(cid,GetOutfitId(data.item), 3) then
    local message = "You have already unlocked that outfit."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Retro" and canPlayerWearOutfitId(cid,GetOutfitId(data.item), 3) then
    local message = "You have already unlocked that outfit."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Mounts" and canPlayerRideMount(cid, GetMountId(data.item)) then
    local message = "You have already unlocked that mount."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

   if data.catId == "Birds" and canPlayerWearBirds(cid, GetBirdsId()) then
    local message = "You have already unlocked that bird."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Wings" and canPlayerWearWing(cid, GetWingsId()) then
    local message = "You have already unlocked that wing."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Auras" and canPlayerWearAura(cid, GetAurasId()) then
    local message = "You have already unlocked that aura."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Shaders" and canPlayerWearShader(cid, GetShaderId()) then
    local message = "You have already unlocked that shader."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Footprints" and getPlayerHasFootPrint(cid, GetFootPrintId(cid)) then
    local message = "You have already unlocked that footprint."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  local payment = premiumPoints - data.price
  if data.catId == "Premium" and not string.find(data.item, "Scroll") then
    local payment = premiumPoints - data.price
    setPlayerPoints(cid, payment)
    doPlayerAddPremiumDays(cid, Getpremiumdaysamount())
    doGratz(cid)
    local message = "You have added "..data.item.." to your account."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--************************************************
elseif data.catId == "Boosts" then
  if string.find(data.item, "Global Exp Boost") then
    if Global_Exp_Time <= 0 then 
      Global_Exp_Time = 3600
    else
    Global_Exp_Time = Global_Exp_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.world_exp_storage, os.time() + Global_Exp_Time)

  local Global_Exp_Boost = {
    {
      id = 3,
      img = "global_exp",
      tooltip = "Global Exp Boost\nWe have increased your EXP Rate by 100%",
      isTimed = true,
      time = Global_Exp_Time
    }
  }

  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Exp_Boost}))
  end
  doGratz(cid)
  doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif string.find(data.item, "Global Loot Boost") then
 if Global_Loot_Time <= 0 then 
  Global_Loot_Time = 3600
else
    Global_Loot_Time = Global_Loot_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.world_loot_storage, os.time() + Global_Loot_Time)

  local Global_Loot_Boost = {
    {
      id = 4,
      img = "global_loot",
      tooltip = "Global Loot Boost\nWe have been increased your Loot Drop Rate by 100%",
      isTimed = true,
      time = Global_Loot_Time
    }
  }

  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Loot_Boost}))
  end
  doGratz(cid)
  doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--********************************************************************************************
elseif string.find(data.item, "Global Skulled Monsters Boost") then
 if Global_Skulled_Time <= 0 then 
  Global_Skulled_Time = 3600
else
    Global_Skulled_Time = Global_Skulled_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.skulled_monster_time, os.time() + Global_Skulled_Time)

  local Global_Skulled_Boost = {
    {
      id = 6,
      img = "global_skulled_monsters",
      tooltip = "Global Skulled Monsters Boost\nWe have been increased your Skulled Monsters Find Rate by 25%",
      isTimed = true,
      time = Global_Skulled_Time
    }
  }
  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Skulled_Boost}))
  end
  doGratz(cid)
  doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif string.find(data.item, "Global Monster's Chest Boost") then
 if Global_Box_Time <= 0 then 
  Global_Box_Time = 3600
else
    Global_Box_Time = Global_Box_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.box_monster_time, os.time() + Global_Box_Time)

  local Global_Box_Boost = {
    {
      id = 5,
      img = "global_chests",
      tooltip = "Global Monster's Chest Boost\nWe have been increased your Monster's Chest Find Rate by 25%",
      isTimed = true,
      time = Global_Box_Time
    }
  }

  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Box_Boost}))
  end
  doGratz(cid)
  doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif string.find(data.item, "Global Buff Orbs Boost") then
 if Global_Orb_Time <= 0 then 
  Global_Orb_Time = 3600
else
    Global_Orb_Time = Global_Orb_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.orb_monster_time, os.time() + Global_Orb_Time)

  local Global_Orb_Boost = {
    {
      id = 7,
      img = "global_orbsOrEffects",
      tooltip = "Global Buff Orbs Boost\nWe have been increased your Buff Orbs Find Rate by 25%",
      isTimed = true,
      time = Global_Orb_Time
    }
  }

  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Orb_Boost}))
  end
  doGratz(cid)
  doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif string.find(data.item, "Global Tasks Boost") then
 if Global_Task_Time <= 0 then 
  Global_Task_Time = 3600
else
    Global_Task_Time = Global_Task_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.world_task_storage, os.time() + Global_Task_Time)

  local Global_Task_Boost_Time = {
    {
      id = 8,
      img = "global_task_boost",
      tooltip = "Global Tasks Boost\n2x task kills world boost",
      isTimed = true,
      time = Global_Task_Time
    }
  }

  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Task_Boost_Time}))
  end
  doGratz(cid)
  doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif not string.find(data.item, "Global") then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddItem(cid, items_id, 1)
  local message = "You have purchased "..data.item.." for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
end
--*******************************************************************
elseif data.catId == "Items" or data.catId == "Extras" then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
   local x = getAllContainerFree(cid)
  if x < 1 then
    local message = "Please make sure that you have free slots."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
    end
    if getPlayerFreeCap(cid) < 100 then
    local message = "Please make sure that you have free capacity."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end
  doGratz(cid)
  setPlayerPoints(cid, payment)
  doPlayerAddItem(cid, items_id, 1)
  local message = "You have purchased "..data.item.." for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--*******************************************************************
elseif data.catId == "Outfits" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddOutfitId(cid, GetOutfitId(data.item), 3)
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." Outfit."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************
elseif data.catId == "Retro" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddOutfitId(cid, GetOutfitId(data.item), 3)
  setPlayerStorageValue(cid, GetOutfitstorage(cid), 1)
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." Outfit."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************
elseif data.catId == "Mounts" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddMount(cid, GetMountId(data.item))
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." mount."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************************
elseif data.catId == "Wings" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddWings(cid, GetWingsId())
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." wings."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************************
elseif data.catId == "Auras" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddAura(cid, GetAurasId())
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." auras."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************************
elseif data.catId == "Birds" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddBirds(cid, GetBirdsId())
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." bird."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************************
elseif data.catId == "Shaders" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddShader(cid, GetShaderId())
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." shader."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************************
elseif data.catId == "Footprints" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddFootPrint(cid, GetFootPrintId(cid))
  addAttributePoint(cid)
  doGratz(cid)
  local message = "Congratulations! You have unlocked "..data.item.." footprint."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
end
doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "updateCoins", data = payment}))
insertHistory(getPlayerAccountId(cid), 0,"Bought "..data.item..".", (data.price) * -1)
return true
end 
--**********************************************************************************************
--**********************************************************************************************
--**********************************************************************************************
if action =="gift" then
  local target = getPlayerGUIDByName(data.player, true)
  local pid = getPlayerByGUID(target)
  local payment = premiumPoints - data.price
  if pid == "" then
    local message = "We couldn't find that player."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if pid == cid then
    local message = "You cannot gift yourself."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if (not pid or (isPlayerGhost(pid) and getPlayerGhostAccess(pid) > getPlayerGhostAccess(cid))) then  
    local message = "We couldn't find that player."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))  
    return true  
  end

  if premiumPoints < data.price then
    local message = "You don't have this amount of coins."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == "Premium" and string.find(data.item, "Scroll") then
    local items_id = getItemIdByName(data.item)
    local payment = premiumPoints - data.price
    setPlayerPoints(cid, payment)
    doPlayerAddItem(pid, items_id, 1)
    local message = "You have purchased "..data.item.." to " .. getPlayerName(pid) .. " for "..data.price.." coins."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    local message = "" .. getPlayerName(cid) .. " purchased "..data.item.." to you."
    doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))

  end

  if data.catId == "Premium" and getPlayerPremiumDays(pid) > 360 then
    local message = "" .. getPlayerName(pid) .. " can't add more than 360 premium days to his account."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}})) 
    return true
  end

  if data.catId == "Outfits" and canPlayerWearOutfitId(pid,GetOutfitId(data.item), 3) then
    local message = "" .. getPlayerName(pid) .. " already have unlocked this outfit."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if data.catId == "Retro" and canPlayerWearOutfitId(pid,GetOutfitId(data.item), 3) then
    local message = "" .. getPlayerName(pid) .. " already have unlocked this outfit."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if data.catId == "Mounts" and (canPlayerRideMount(pid, GetMountId(data.item))) then
    local message = "" .. getPlayerName(pid) .. " have already unlocked that mount."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end
  if data.catId == "Wings" and canPlayerWearWing(pid, GetWingsId()) then
    local message = "" .. getPlayerName(pid) .. " have already unlocked that wing."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if data.catId == "Auras" and canPlayerWearAura(pid, GetAurasId()) then
    local message = "" .. getPlayerName(pid) .. " have already unlocked that aura."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if data.catId == "Shaders" and canPlayerWearShader(pid, GetShaderId()) then
    local message = "" .. getPlayerName(pid) .. " have already unlocked that shader."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if data.catId == "Premium" and not string.find(data.item, "Scroll") then
    local payment = premiumPoints - data.price
    setPlayerPoints(cid, payment)
    doPlayerAddPremiumDays(pid, Getpremiumdaysamount())
    doGratz(cid)
    doGratz(pid)
    local message = "You have added "..data.item.." to " .. getPlayerName(pid) .. " account."
    doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    local message = "" .. getPlayerName(cid) .. " added "..data.item.." to your account."
    doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--***************************************************************************
elseif data.catId == "Boosts" then
  if string.find(data.item, "Global") then
   local message = "You can't gift global boost."
   doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
   return true
 end
 if not string.find(data.item, "Global") then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddItem(pid, items_id, 1)
  doGratz(cid)
    doGratz(pid)
  local message = "You have purchased "..data.item.." to " .. getPlayerName(pid) .. " for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "" .. getPlayerName(cid) .. " purchased "..data.item.." to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
end
--************************************************
elseif data.catId == "Items" or data.catId == "Extras" then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddItem(pid, items_id, 1)
  doGratz(cid)
    doGratz(pid)
  local message = "You have purchased "..data.item.." to " .. getPlayerName(pid) .. " for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "" .. getPlayerName(cid) .. " purchased "..data.item.." to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--*******************************************************************
elseif data.catId == "Outfits" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddOutfitId(pid, GetOutfitId(data.item), 3)
  doGratz(cid)
    doGratz(pid)
    addAttributePoint(pid)
  local message = "you have unlocked "..data.item.." Outfit for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." outfit to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--******************************************************
elseif data.catId == "Retro" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddOutfitId(pid, GetOutfitId(data.item), 3)
  setPlayerStorageValue(pid, GetOutfitstorage(cid), 1)
  addAttributePoint(pid)
  doGratz(cid)
    doGratz(pid)
  local message = "you have unlocked "..data.item.." Outfit for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." outfit to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--****************************************************** 
elseif data.catId == "Mounts" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddMount(pid, GetMountId(data.item))
  doGratz(cid)
    doGratz(pid)
    addAttributePoint(pid)
  local message = "You have unlocked "..data.item.." mount for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." mount to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--******************************************************************
elseif data.catId == "Wings" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddWings(pid, GetWingsId())
  addAttributePoint(pid)
  doGratz(cid)
    doGratz(pid)
  local message = "You have unlocked "..data.item.." wing for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." wing to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--******************************************************************
elseif data.catId == "Auras" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddAura(pid, GetAurasId())
  addAttributePoint(pid)
  doGratz(cid)
    doGratz(pid)
  local message = "You have unlocked "..data.item.." aura for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." aura to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--******************************************************************
elseif data.catId == "Birds" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddBirds(pid, GetBirdsId())
  addAttributePoint(pid)
  doGratz(cid)
    doGratz(pid)
  local message = "You have unlocked "..data.item.." bird for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." bird to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--******************************************************************
elseif data.catId == "Shaders" then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddShader(pid, GetShaderId())
  addAttributePoint(pid)
  doGratz(cid)
    doGratz(pid)
  local message = "You have unlocked "..data.item.." shader for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." shader to you."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Gifting", message = message}}))
end
doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "updateCoins", data = payment}))
insertHistory(getPlayerAccountId(cid), 0,"sent Gifting  "..data.item.." to " .. getPlayerName(pid) .. ".", (data.price) * -1)
insertHistory(getPlayerAccountId(pid), 0,"Gifting  "..data.item.." from " .. getPlayerName(cid) .. ".", (data.price) * -1)
return true
end  
--*****************************************************************************************
--*****************************************************************************************
if action == "transfer" then
  local target = getPlayerGUIDByName(data.name, true)
  local pid = getPlayerByGUID(target)
  local balance =  tonumber(data.amount)

  if type(balance) ~= "number" then
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
   doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid value.")
   return true
 end

 if balance <= 0 then
  doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
  doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Check if the new value is greater than 0.")
  balance = 0
  return true
end
if balance ~= math.floor(balance) then
  balance = math.floor(balance)
end

if pid == "" then
  local message = "We couldn't find that player."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}}))
  return true
end

if pid == cid then
  local message = "You cannot transfer premium coins to yourself."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}}))
  return true
end

if balance <= 0 then
  local message = "Missing amount of premium coins."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}}))
  return true
end


if (not pid or (isPlayerGhost(pid) and getPlayerGhostAccess(pid) > getPlayerGhostAccess(cid))) then  
  local message = "We couldn't find that player."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}}))  
  return true  
end

if getPlayerAccountId(cid) == getPlayerAccountId(pid) then 
  local message = "You cannot transfer premium coins to a character in the same account."
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}})) 
  return true
end

local pointtrans = getPlayerPoints(pid)
if premiumPoints < balance then
  local message = "You don't have this amount of coins."
  doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}})) 
  return true
end

local message = "You have transferred " .. balance .. " premium coin(s) to " .. getPlayerName(pid) .. " successfully."
doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}})) 
local transpayment = premiumPoints - balance
setPlayerPoints(cid, transpayment)
pointtrans = (pointtrans+balance)
setPlayerPoints(pid, pointtrans)
local message = "Player (" .. getPlayerName(cid) .. ") transferred "..balance.." premium point(s) to you."
doSendPlayerExtendedOpcode(pid,Store_Opcode, json.encode({action = "message", data = {title = "Transfering", message = message}}))
doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "updateCoins", data = transpayment}))
insertHistory(getPlayerAccountId(pid), 0, getPlayerName(cid) .. " transfered you this amount.", balance)
  insertHistory(getPlayerAccountId(cid), 0, "You transfered this amount to " .. getPlayerName(pid)..".", -1 * balance) -- negative
 doGratz(cid)
    doGratz(pid)
  return true
end

if action == "openHistory" then
  if (exhaustion.check(cid, 17099)) then
		return true,  doPlayerPopupFYI(cid, "You will be able to use store again in  "..exhaustion.get(cid, 17099).." seconds.")
   end
   exhaustion.set(cid, 17099, 2)
  doSendPlayerExtendedOpcode(cid,Store_Opcode, json.encode({action = "historyUpdate", data = retrieveHistoryEntries(getPlayerAccountId(cid))}))
  print(data)
  return true
end

end
return true
end