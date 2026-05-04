local function StartWorldGlobaleBoost(amount)
  if not amount or amount <= 0 then
    amount = 1 -- Default to 1 hour if no valid amount is provided
  end

  local boostDuration = amount * 3600 -- Convert hours to seconds
  local currentTime = os.time()
  local Global_Exp_Time = math.max(getStorage(GlobalStorageKeys.world_exp_storage) - currentTime, 0)

  Global_Exp_Time = Global_Exp_Time + boostDuration -- Add the requested boost time

  doSetStorage(GlobalStorageKeys.world_exp_storage, currentTime + Global_Exp_Time)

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

function onDeath(cid, corpse, deathList)
  local name = string.lower(getCreatureName(cid))
  if(name == "infernal sovereign") then
    StartWorldGlobaleBoost(3)
    doExecuteRaid("Wolrd Bosses Monster")
    doBroadcastMessage("Infernal Sovereign, the World Boss, has been defeated! Enjoy 3 hours of Global EXP Boost!.", MESSAGE_STATUS_WARNING)
    elseif(name == "cataclysm overlord") then
StartWorldGlobaleBoost(3)
doExecuteRaid("Wolrd Bosses Monster")
    doBroadcastMessage("Cataclysm Overlord, the World Boss, has been defeated! Enjoy 3 hours of Global EXP Boost!.", MESSAGE_STATUS_WARNING)
    elseif(name == "soulshatter colossus") then
      StartWorldGlobaleBoost(3)
      doExecuteRaid("Wolrd Bosses Monster")
     doBroadcastMessage("Soulshatter Colossus, the World Boss, has been defeated! Enjoy 3 hours of Global EXP Boost!.", MESSAGE_STATUS_WARNING)
  end
  return true
end
