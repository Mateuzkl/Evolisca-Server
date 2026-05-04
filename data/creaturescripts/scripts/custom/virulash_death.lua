local function StartGlobaleBoost()
  local Global_Exp_Time = math.max(getStorage(GlobalStorageKeys.world_exp_storage) - os.time(), 0)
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
  
  
  return true
end

local function StartGlobaleBoostLoot()
  local Global_Loot_Time = math.max(getStorage(GlobalStorageKeys.world_loot_storage) - os.time(), 0)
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
  
  return true
end

function onDeath(cid, corpse, deathList)
	local name = string.lower(getCreatureName(cid))
	if(name == "virulash") then
			StartGlobaleBoost()
			StartGlobaleBoostLoot()
			doBroadcastMessage("Upon reaching this point, it means that we have real heroes. Therefore, we have decided to reward everyone with a One hour Global Exp and Global Loot, and we hope that everyone will be happy.", MESSAGE_STATUS_WARNING)
	end
	return true
end
