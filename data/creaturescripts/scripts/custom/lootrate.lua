local config = {
	extra_loot_rate = 1,	-- 1 extra loot rate means (normal + extra)
	loot_potion_storage = PlayerStorageKeys.loot_potion_time,
--*********************************************************************
    world_loot_storage = GlobalStorageKeys.world_loot_storage,
    world_loot_rate = 1,
--*********************************************************************
   orb_loot_storage = PlayerStorageKeys.orb_extra_loot_storage_time,
   orb_loot_rate = 0.50,
--*********************************************************************
	normal_loot_rate = 0
}

function onThink(cid)
	if isPlayer(cid) then
		local loot_rate_potion = 0
		local loot_rate_globale = 0
		local loot_rate_orb = 0
		if getPlayerStorageValue(cid, config.loot_potion_storage) >= os.time() then --loot potions
			loot_rate_total = config.extra_loot_rate
		else
			loot_rate_total = 0
		end
		
		if getStorage(config.world_loot_storage)  >= os.time() then --globale loot
			loot_rate_globale = config.world_loot_rate
		else
			loot_rate_globale = 0
			end

		if getPlayerStorageValue(cid, config.orb_loot_storage)  >= os.time() then --globale loot
			loot_rate_orb = config.orb_loot_rate
		else
			loot_rate_orb = 0
			end

		doPlayerSetSpecialRateLoot(cid, loot_rate_globale + loot_rate_total + loot_rate_orb)
		end
	return true
end


function onLogin(cid)
		if isPlayer(cid) then
			 local potion_time =tonumber(getPlayerStorageValue(cid, config.loot_potion_storage)- os.time()) 
			 local Global_Loot_time = tonumber(getStorage(config.world_loot_storage)- os.time())
			local potion = {
	{id = 2, img = "loot_boost", tooltip = "Loot Boost\nYou have been increased your Loot Drop Rate by 100%", isTimed = true, time = potion_time}
}
local Global_Loot_Boost = {
{id = 4, img = "global_loot", tooltip = "Global Loot Boost\nWe have been increased your Loot Drop Rate by 50%", isTimed = true, time = Global_Loot_time}
}
		if getPlayerStorageValue(cid, config.loot_potion_storage) >= os.time() then
				doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = potion}))
		end
		if getStorage(config.world_loot_storage) >= os.time() then
				doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = Global_Loot_Boost}))
		end
	end
	return true
end