function getPlayerStartedTasksName(cid)
    local tmp = ""
    for k, v in pairs(tasks) do
        if getCreatureStorage(cid, QUESTSTORAGE_BASE + k) > 0 and getCreatureStorage(cid, QUESTSTORAGE_BASE + k) < 2 then
            if tmp ~= "" then
                tmp = tmp .. ", "
            end
            tmp = tmp .. v.name:lower()
        end
    end
    if tmp ~= "" then
        tmp = "You have started tasks: " .. tmp .. ". Say: !tasks task_name\nYour task points: " .. getCreatureStorage(cid, POINTSSTORAGE) .. "."
    else
        tmp = "You have no started tasks.\nYour task points: " .. getCreatureStorage(cid, POINTSSTORAGE) .. "."
    end
    return tmp
end

function onExtendedOpcode(cid, opcode, buffer)

 if opcode == 30 then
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
 if action ~= "refreshTracker" then
	return true
 end
local tasks_table = {
    [1] = {name = "carrion worm", outfit = 26, monsters = "carrion worm", level = {8, 500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("Carrion Worm")), required = 100, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("Carrion Worm")), expReward = 0, items = {{3043, math.random(3, 3)}}},
    [2] = {name = "orc", outfit = 5, monsters = "orc warlord, orc leader, orc shaman", level = {8, 500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("orc")), required = 200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("orc")), expReward = 1, items = {{3043, math.random(5, 5)}}},
    [3] = {name = "skeleton", outfit = 33, monsters = "Skeleton, Skeleton Warrior", level = {8, 500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("Skeleton")), required = 200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("Skeleton")), expReward = 1, items = {{3043, math.random(5, 5)}}},
    [4] = {name = "minotaur", outfit = 25, monsters = "minotaur, minotaur archer, minotaur guard, minotaur mage", level = {8, 500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("minotaur")), required = 200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("Minotaur")), expReward = 1, items = {{3043, math.random(5, 5)}}},
    [5] = {name = "cyclops", outfit = 277, monsters = "cyclops smith", level = {8, 500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("cyclops")), required = 200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("Cyclops")), expReward = 1, items = {{3043, math.random(5, 5)}}},
    [6] = {name = "demon Skeleton", outfit = 37, monsters = "demon skeleton", level = {8, 500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("demon skeleton")), required = 200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("Demon Skeleton")), expReward = 1, items = {{3043, math.random(5, 5)}}},
    [7] = {name = "dragon", outfit = 34, monsters = "dragon",repeated = 0, level = {8, 200000}, required = 300, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("dragon")), stats = GetTaskstats(cid, "dragon"), expReward = 0, items = {{35572, math.random(0, 100)}}},
    [8] = {name = "bog raider", outfit = 299, monsters = "bog raider", level = {8, 500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("bog raider")), required = 200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("Bog Raider")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [9] = {name = "wailing widow", outfit = 347, monsters = "wailing widow",  level = {8, 200000}, repeated = 0,required = 300, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("Wailing Widow")), expReward = 0, items = {{35572, math.random(0, 100)}}},
    [10] = {name = "sea serpent", outfit = 275, monsters = "sea serpent", level = {200, 100000}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("sea serpent")), required = 500, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("sea serpent")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [11] = {name = "hero", outfit = 73, monsters = "hero", level = {200, 200000}, repeated = 0, required = 650, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("hero")), expReward = 0, items = {{35572, math.random(0, 0)}}},
    [12] = {name = "dragon lord", outfit = 39, monsters = "dragon lord", level = {200, 1000}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("dragon lord")), required = 500, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("dragon lord")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [13] = {name = "serpent spawn", outfit = 220, monsters = "serpent spawn", level = {200, 1000}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("serpent spawn")), required = 500, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("serpent spawn")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [14] = {name = "hydra", outfit = 121, monsters = "hydra", level = {200, 200000}, repeated = 0, required = 650, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("hydra")), expReward = 0, items = {{35572, math.random(0, 0)}}},
    [15] = {name = "medusa", outfit = 330, monsters = "medusa", level = {200, 1000}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("medusa")), required = 500, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("medusa")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [16] = {name = "necromancer", outfit = 9, monsters = "necromancer",repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("necromancer")), level = {200, 1000}, required = 500, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("necromancer")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [17] = {name = "frost dragon", outfit = 248, monsters = "frost dragon", level = {200, 1000}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("frost dragon")), required = 500, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("frost dragon")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [18] = {name = "fury", outfit = 149, monsters = "fury",  level = {200, 200000}, repeated = 0,required = 650, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("fury")), expReward = 0, items = {{35572, math.random(0, 0)}}},
    [19] = {name = "warlock", outfit = 130, monsters = "warlock", level = {200, 1000}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("warlock")), required = 500, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("warlock")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [20] = {name = "ghastly dragon", outfit = 351, monsters = "ghastly dragon", level = {600, 1500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("ghastly dragon")), required = 700, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("ghastly dragon")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [21] = {name = "draken elite", outfit = 362, monsters = "draken elite", level = {600, 200000}, repeated = 0, required = 900, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("draken elite")), expReward = 0, items = {{35572, math.random(0, 0)}}},
    [22] = {name = "undead dragon", outfit = 231, monsters = "undead dragon", level = {600, 1500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("undead dragon")), required = 700, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("undead dragon")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [23] = {name = "behemoth", outfit = 55, monsters = "behemoth", level = {600, 200000}, repeated = 0, required = 900, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("behemoth")), expReward = 0, items = {{35572, math.random(0, 0)}}},
    [24] = {name = "lizard chosen", outfit = 344, monsters = "lizard chosen", level = {600, 1500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("lizard chosen")), required = 700, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("lizard chosen")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [25] = {name = "grim reaper", outfit = 300, monsters = "grim reaper", level = {600, 200000}, repeated = 0, required = 1000, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("grim reaper")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [26] = {name = "ice island", outfit = 257, monsters = "ice golem, frost maiden, tundra troll, azure dragon",repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("ice island")), level = {600, 1500}, required = 1200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("ice island")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [27] = {name = "the hive", outfit = 457, monsters = "spidris, waspoid, spitter, crawler", level = {600, 1500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("the hive")), required = 1200, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("the hive")), expReward = 1, items = {{35572, math.random(1, 1)}}},
    [28] = {name = "hellfire fighter", outfit = 243, monsters = "hellfire fighter",  level = {600, 1500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("hellfire fighter")),required = 1800, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("hellfire fighter")), expReward = 1, items = {{35572, math.random(0, 0)}}},
    [29] = {name = "fungus", outfit = 488, monsters = "humorless fungus, humongous fungus, hideous fungus", level = {600, 1500}, repeated = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("fungus")), required = 2000, killed = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName("fungus")), expReward = 1, items = {{35572, math.random(1, 1)}}}
  }
  local tmp = ""
    for k, v in pairs(tasks_table) do
        if getCreatureStorage(cid, QUESTSTORAGE_BASE + k) > 0 and getCreatureStorage(cid, QUESTSTORAGE_BASE + k) < 2 then
            if tmp ~= "" then
                tmp = tmp .. ", "
            end
            tmp = tmp .. v.name:lower()
        end
    end

    local trackerInfo = {
 [1] = {
  name = tmp,
  outfitid = {type = 1270, head = 50, body = 50, legs = 50, feet = 50, addons = 3},
  killsrequired= 2000,
  currentKills = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName(tmp))
 },
 [2] = {
  name = tmp,
  outfitid = {type = 50, head = 50, body = 50, legs = 50, feet = 50, addons = 3},
  killsrequired = 3000,
  currentKills = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName(tmp))
 },
 [3] = {
  name = tmp,
  outfitid = {type = 50, head = 50, body = 50, legs = 50, feet = 50, addons = 3},
  killsrequired = 3000,
  currentKills = getCreatureStorage(cid, KILLSSTORAGE_BASE + getTaskByName(tmp))
 }
}
    doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "open", data = available}))
    end
    return true
end
