function onExtendedOpcode(cid, opcode, buffer)

 if opcode == 150 then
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

local exp_potion_time = tonumber(getPlayerStorageValue(cid, PlayerStorageKeys.Exp_potion_time)- os.time()) 
local Global_Exp_time = tonumber(getStorage(GlobalStorageKeys.world_exp_storage)- os.time())
local Global_Light_Time = math.max(getStorage(GlobalStorageKeys.endgame_amulet_light_storage) - os.time(), 0)
local dung_potion_time = tonumber(getPlayerStorageValue(cid, PlayerStorageKeys.dungeon_exp_potion)- os.time()) 



local dungeon_icon = {{id = 8, img = "buff_exp_3", tooltip = "Dung Exp Boost\nYou have been increased your EXP Rate by 50%", isTimed = true, time = dung_potion_time}}
local exp_potion_icon = {{id = 2, img = "exp_boost", tooltip = "Exp Boost\nYou have been increased your EXP Rate by 25%", isTimed = true, time = exp_potion_time}}
local Global_Exp_Icon = {{id = 3, img = "global_exp", tooltip = "Global Exp Boost\nWe have been increased your EXP Rate by 100%", isTimed = true, time = Global_Exp_time}}
local Global_Light_Icon = {{id = 9, img = "restart_time", tooltip = "Global Light Boost\nWe have increased the light", isTimed = true, time = Global_Light_Time}}


local loot_potion_time =tonumber(getPlayerStorageValue(cid, PlayerStorageKeys.loot_potion_time)- os.time()) 
local Global_Loot_time = tonumber(getStorage(GlobalStorageKeys.world_loot_storage)- os.time())
local loot_potion_icon = {{id = 1, img = "loot_boost", tooltip = "Loot Boost\nYou have been increased your Loot Drop Rate by 100%", isTimed = true, time = loot_potion_time}}
local Global_Loot_Icon = {{id = 4, img = "global_loot", tooltip = "Global Loot Boost\nWe have been increased your Loot Drop Rate by 100%", isTimed = true, time = Global_Loot_time}}


local Global_skulled_monster = tonumber(getStorage(GlobalStorageKeys.skulled_monster_time)- os.time())
local Global_Skulled_Boost = {{id = 6, img = "global_skulled_monsters", tooltip = "Global Skulled Monsters Boost\nWe have been increased your Skulled Monsters Find Rate by 25%", isTimed = true, time = Global_skulled_monster}}
      
local Global_box_monster = tonumber(getStorage(GlobalStorageKeys.box_monster_time)- os.time())
local Global_Box_Boost = {{id = 5, img = "global_chests", tooltip = "Global Monster's Chest Boost\nWe have been increased your Monster's Chest Find Rate by 25%", isTimed = true, time = Global_box_monster}}
      
local Global_orb_monster = tonumber(getStorage(GlobalStorageKeys.orb_monster_time)- os.time())
local Global_Orb_Boost = {{id = 7, img = "global_orbsOrEffects", tooltip = "Global Buff Orbs Boost\nWe have been increased your Buff Orbs Find Rate by 25%", isTimed = true, time = Global_orb_monster}}
      
local Global_task_monster = tonumber(getStorage(GlobalStorageKeys.world_task_storage)- os.time())
local Global_Task_Boost = {{id = 8, img = "global_task_boost", tooltip = "Global 2x Task Boost\n2x task kills world boost", isTimed = true, time = Global_task_monster}}
      
if action == "refresIcons" then
if getPlayerStorageValue(cid, PlayerStorageKeys.Exp_potion_time) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = exp_potion_icon}))
    end
if getPlayerStorageValue(cid, PlayerStorageKeys.dungeon_exp_potion) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = dungeon_icon}))
    end
if getStorage(GlobalStorageKeys.world_exp_storage) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Exp_Icon}))
    end

if getStorage(GlobalStorageKeys.Global_Light_Time) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Light_Icon}))
    end
if getPlayerStorageValue(cid, PlayerStorageKeys.loot_potion_time) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = loot_potion_icon}))
    end
if getStorage(GlobalStorageKeys.world_loot_storage) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Loot_Icon}))
    end
if getStorage(GlobalStorageKeys.skulled_monster_time) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Skulled_Boost}))
    end
if getStorage(GlobalStorageKeys.box_monster_time) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Box_Boost}))
    end
if getStorage(GlobalStorageKeys.orb_monster_time) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Orb_Boost}))
    end
if getStorage(GlobalStorageKeys.world_task_storage) >= os.time() then
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Task_Boost}))
    end
end
end
      return true
  end