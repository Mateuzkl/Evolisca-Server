local config = {
	[23550] = {	-- item UID
		storage = GlobalStorageKeys.serpent_spawn_lever_boss, -- done
		bossName = "Toxic Coil",
		bossPos = {x = 1064, y = 871, z = 7}, -- boss pos
		bosscheck = {x = 1064, y = 871, z = 7}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

	[23551] = {	-- item UID
		storage = GlobalStorageKeys.hellspawn_lever_boss, -- done
		bossName = "Hellfire Warden",
		bossPos = {x = 1902, y = 1153, z = 7}, -- boss pos
		bosscheck = {x = 1902, y = 1153, z = 7}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

    [23552] = {	-- item UID
		storage = GlobalStorageKeys.lizard_chosen_lever_boss, -- done
		bossName = "Flamebound Fiend",
		bossPos = {x = 287, y = 343, z = 6}, -- boss pos
		bosscheck = {x = 287, y = 343, z = 6}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

	 [23553] = {	-- item UID
		storage = GlobalStorageKeys.the_hive_lever_boss, -- done
		bossName = "Crimson Tormentor",
		bossPos = {x = 2147, y = 897, z = 7}, -- boss pos
		bosscheck = {x = 2147, y = 897, z = 7}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

	[23554] = {	-- item UID
		storage = GlobalStorageKeys.braindeath_lever_boss,--done
		bossName = "Fangmire",
		bossPos = {x = 1590, y = 2550, z = 6}, -- boss pos
		bosscheck = {x = 1590, y = 2550, z = 6}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

	[23555] = {	-- item UID
		storage = GlobalStorageKeys.cursed_ape_lever_boss,--done
		bossName = "Shadowfang Alpha",
		bossPos = {x = 1820, y = 2880, z = 7}, -- boss pos
		bosscheck = {x = 1820, y = 2880, z = 7}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

	[23556] = {	-- item UID
		storage = GlobalStorageKeys.deepling_warrior_lever_boss,
		bossName = "Shadowfin Overlord",
		bossPos = {x = 2217, y = 1084, z = 7}, -- boss pos
		bosscheck = {x = 2217, y = 1084, z = 7}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

	[23557] = {	-- item UID
		storage = GlobalStorageKeys.plaguesmith_lever_boss,
		bossName = "Molten Dread",
		bossPos = {x = 1558, y = 732, z = 6}, -- boss pos
		bosscheck = {x = 1558, y = 732, z = 6}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	},

	[23558] = {	-- item UID
		storage = GlobalStorageKeys.nerubian_lever_boss,
		bossName = "Vile Serpent",
		bossPos = {x = 1786, y = 567, z = 7}, -- boss pos
		bosscheck = {x = 1786, y = 567, z = 7}, -- boss pos
		itemsToCheck = {{33926, 1}, {40407, 10}},
		itemsMessage = "(1 artifact crystal, 10 star coins)"
	}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		local item_uid = config[item.uid]
		if item_uid then
		if getStorage(item_uid.storage) >= os.time() then
		local time_left = timeString(getStorage(item_uid.storage) - os.time())
		--return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one in "..time_left..".") 
	return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the lever is currently on cooldown. You can try again in "..time_left..".") 
	end 
	local iToCheck = item_uid.itemsToCheck
	 for i = 1, #iToCheck do
      if not (getPlayerItemCount(cid, iToCheck[i][1]) >= iToCheck[i][2]) then
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, you doesn't have the required items. "..item_uid.itemsMessage.."")
                return true
            end
        end

	local monster_there = false
	local monster_id = nil
	
	local toPos = item_uid.bosscheck -- inside magma arena player pos
	
	local specs = getSpectators(toPos, 12, 12, false)	
	if(specs == nil) then
		monster_there = false
	else
		for _, pid in ipairs(specs) do
			if(isMonster(pid) and getCreatureName(pid) == item_uid.bossName) then
				monster_there = true
				monster_id = pid
			end
		end
	end 

	if(monster_there) then		
		doRemoveCreature(monster_id)
	end
	for i = 1, #iToCheck do
         doPlayerRemoveItem(cid, iToCheck[i][1], iToCheck[i][2])
                        end

				doSummonCreature(item_uid.bossName, item_uid.bossPos) 
				doSetStorage(item_uid.storage, math.floor(os.time() + 7200))

			end
		end
	return true
end
