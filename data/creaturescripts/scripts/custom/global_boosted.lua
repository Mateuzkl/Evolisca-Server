local config = {
	skulled_monster_rate = 8,	-- 1 extra loot rate means (normal + extra)
	skulled_monster_storage = GlobalStorageKeys.skulled_monster_time,
--*********************************************************************
    box_monster_storage = GlobalStorageKeys.box_monster_time,
    box_monster_rate = 2,
--*********************************************************************
   orb_monster_storage = GlobalStorageKeys.orb_monster_time,
    orb_monster_rate = 2,
--*********************************************************************
	normal_loot_rate = 0
}

function onThink(cid)
	if isPlayer(cid) then
		if getStorage(config.skulled_monster_storage) >= os.time() then
			setPlayerStorageValue(cid, 881024, config.skulled_monster_rate)
			else
			doPlayerSetStorageValue(cid, 881024, 4)
			end
		if getStorage(config.box_monster_storage) >= os.time() then 
			setPlayerStorageValue(cid, PlayerStorageKeys.box_monster_storage, config.box_monster_rate)
			else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.box_monster_storage, 1)
			end
		if getStorage(config.orb_monster_storage) >= os.time() then 
			setPlayerStorageValue(cid, PlayerStorageKeys.orb_monster_storage, config.orb_monster_rate)
			else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.orb_monster_storage, 1)
			end
	end
	return true
end
