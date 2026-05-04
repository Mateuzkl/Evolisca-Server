local config = {
  ["Ashee"] = {
    name = "Ashee",
    Positions = {
       {x = 2475, y = 1132, z = 9},
       {x = 2520, y = 996, z = 8},
       {x = 131, y = 1253, z = 4},
       {x = 166, y = 1201, z = 6},
       {x = 2528, y = 497, z = 7},
       {x = 2567, y = 389, z = 8}
     },
    storage = GlobalStorageKeys.ashee_boss,
    time_to_spawn = 12 * 60 * 60 -- 12 hour
  },
  ["Cinnamon Ibex"] = {
    name = "Cinnamon Ibex",
    Positions = {
       {x = 201, y = 1214, z = 3},
       {x = 243, y = 1180, z = 7},
       {x = 186, y = 1263, z = 6},
       {x = 110, y = 1263, z = 3},
       {x = 238, y = 1214, z = 3},
       {x = 229, y = 1125, z = 7}
     },
    storage = GlobalStorageKeys.cinnamon_ibex_boss,
    time_to_spawn = 12 * 60 * 60 -- 12 hour
  },
  ["Hibernal Moth"] = {
    name = "Hibernal Moth",
    Positions = {
       {x = 1368, y = 2630, z = 7},
       {x = 1688, y = 2652, z = 6},
       {x = 1589, y = 2807, z = 7},
       {x = 1824, y = 2952, z = 7},
       {x = 1516, y = 2905, z = 7}
     },
    storage = GlobalStorageKeys.hibernal_moth_boss,
    time_to_spawn = 3 * 60 * 60 -- 12 hour
  },
  ["Dromedary"] = {
    name = "Dromedary",
    Positions = {
       {x = 1579, y = 548, z = 7}, -- in Behemoth 
       {x = 1614, y = 1134, z = 7}, -- in Tortoise 
       {x = 1909, y = 1171, z = 7}, -- in Hellspawn 
       {x = 1975, y = 1359, z = 12}, -- in mystic ember ring quest
       {x = 1101, y = 848, z = 7}  -- in Serpent Spawn 
     },
    storage = GlobalStorageKeys.dromedary_mount,
    time_to_spawn = 3 * 60 * 60 -- 12 hour
  }
}

function onDeath(cid, corpse, deathList, pos)
  if isMonster(cid) then
    local boss = config[getCreatureName(cid)]
    if boss then
        local function respawnBoss()
          local pos = boss.Positions[math.random(#boss.Positions)]
          doCreateMonster(boss.name, pos, false, true)
          doSendMagicEffect(pos, CONST_ME_TELEPORT)
          doSetStorage(boss.storage, 0)
      end
        addEvent(respawnBoss, boss.time_to_spawn * 1000)
        doSetStorage(boss.storage, math.floor(os.time() + boss.time_to_spawn))
      end
    end
  return true
end
