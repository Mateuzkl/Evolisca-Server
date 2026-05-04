function onUse(cid, item, fromPosition, itemEx, toPosition)
local test = {
	{id = 4, img = "global_loot", tooltip = "Global Loot Boost\nWe have been increased your Loot Drop Rate by 50%", isTimed = true, time = 3600}
--[[ {id = 1, img = "exp_boost", tooltip = "Exp Boost\nYou have been increased your EXP Rate by 30%", isTimed = true, time = 65},
 
 {id = 3, img = "global_exp", tooltip = "Global Exp Boost\nWe have been increased your EXP Rate by 50%", isTimed = true, time = 38},
 {id = 4, img = "global_loot", tooltip = "Global Loot Boost\nWe have been increased your Loot Drop Rate by 50%", isTimed = true, time = 36},
 {id = 5, img = "global_chests", tooltip = "Global Monster's Chest Boost\nWe have been increased your Monster's Chest Find Rate by 25%", isTimed = true, time = 32},
 {id = 6, img = "global_skulled_monsters", tooltip = "Global Skulled Monsters Boost\nWe have been increased your Skulled Monsters Find Rate by 25%", isTimed = true, time = 33},
 {id = 7, img = "global_orbsOrEffects", tooltip = "Global Buff Orbs Boost\nWe have been increased your Buff Orbs Find Rate by 25%", isTimed = true, time = 35},
 {id = 8, img = "restart_time", tooltip = "fast restart", isTimed = true, time = 40}]]--
}
if getStorage(GlobalStorageKeys.world_loot_storage) <= 0 then
doSetStorage(GlobalStorageKeys.world_loot_storage,1)
addEvent(doSetStorage, 60*60*1000, GlobalStorageKeys.world_loot_storage, 0)
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = test}))
doRemoveItem(item.uid, 1)
end
	return true		
end
