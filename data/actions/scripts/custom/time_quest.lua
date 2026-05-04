function onUse(cid,item,fromPosition,itemEx,toPosition)
  if getStorage(GlobalStorageKeys.endgame_amulet_item_storage) >= os.time() then
   local time_left = timeString(getStorage(GlobalStorageKeys.endgame_amulet_item_storage) - os.time())
    --return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one in "..time_left..".") 
  return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, we have enough light right now. Please try again in "..time_left..".") 
  end 

local config = {
  { -- boss event
    from_pos = {x = 564, y = 923, z = 14}, 
    to_pos = {x = 773, y = 1122, z = 14}
  },  
  exhaustion_time = 5
}

 local posCheck = false
       for i = 1, #config do
            if isInRange(getPlayerPosition(cid), config[i].from_pos, config[i].to_pos) then
                posCheck = true
            end
        end
        if posCheck == true then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, You can't use the light in quest area.")
        end

local Global_Light_Time = math.max(getStorage(GlobalStorageKeys.endgame_amulet_light_storage) - os.time(), 0)

    if Global_Light_Time <= 0 then 
      Global_Light_Time = 3600
    else
    Global_Light_Time = Global_Light_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.endgame_amulet_light_storage, os.time() + Global_Light_Time)

  local Global_Restart_Time = {
    {
      id = 9,
      img = "restart_time",
      tooltip = "Global Light Boost\nWe have increased the light",
      isTimed = true,
      time = Global_Light_Time
    }
  }

  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Restart_Time}))
  end
  doGratz(cid)
  doBroadcastMessage(""..getPlayerName(cid).." unlocked the light to can see what are you doing.")
  doSetStorage(GlobalStorageKeys.endgame_amulet_item_storage, math.floor(os.time() + 3600))
doRemoveItem(item.uid, 1)
    return true
end
