function onUse(cid,item,fromPosition,itemEx,toPosition)
  if getStorage(GlobalStorageKeys.world_exp_parchment_storage) >= os.time() then
   local time_left = timeString(getStorage(GlobalStorageKeys.world_exp_parchment_storage) - os.time())
    --return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one in "..time_left..".") 
  return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the global experience boost is currently active. Please try again in "..time_left..".") 
  end 

local Global_Exp_Time = math.max(getStorage(GlobalStorageKeys.world_exp_storage) - os.time(), 0)
    local Global_Loot_Time = math.max(getStorage(GlobalStorageKeys.world_loot_storage)- os.time(), 0)
    local Global_Skulled_Time = math.max(getStorage(GlobalStorageKeys.skulled_monster_time)- os.time(), 0)
    local Global_Box_Time = math.max(getStorage(GlobalStorageKeys.box_monster_time)- os.time(), 0)
    local Global_Orb_Time = math.max(getStorage(GlobalStorageKeys.orb_monster_time)- os.time(), 0)
    local Global_Task_Time = math.max(getStorage(GlobalStorageKeys.world_task_storage)- os.time(), 0)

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
  doBroadcastMessage(""..getPlayerName(cid).." unlocked Global Exp Boost for one hour.")
  doSetStorage(GlobalStorageKeys.world_exp_parchment_storage, math.floor(os.time() + 3600))
doRemoveItem(item.uid, 1)
    return true
end
