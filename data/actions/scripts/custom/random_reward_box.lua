function onUse(cid, item, fromPosition, itemEx, toPosition)
	local items = {
		"25413",	--	shroud of despair 
		"15407",	--	depth lorica
		"40351",	--	ancestor legs
        "40949", --	kraken boots
		"6433",	--	necromancer shield
		"41197",	--	 infinity potions
		"41044",	--	exp potions.
		"41051",	--	super upgrade stones
		"41046",	--	remove upgraded stone
		"5903",	--	Ferumbras hat
		"10138",	--	Golden Account Scroll 2 days
		"37456",	--	rich ring
		"43466",	--	Ringtail Waccoon mount
		"37465",	--	poltergeist_outfit
		"37458",	--	giant topazs (add talent point)
		"24776",	--	stamina refiller
		"41241",	--	Boss Raid Parchments
		"2131",	--	yalahari amulet
		"8930",	--	emerald sword
		"2452",	--	heavy mace
		"5785",	--	2 days premium
		"9955",	--	vampiric crest
		"41048",	--	normal upgrade stones
		"9955",	--	vampiric crest (ammo slot)
		"41305",	--	Rich Doll (charm)
		"41352",	--	wanda fishes
		"13529",	--	Spawn Parchment
		"11241",	--	expedition backpack
		"10518",	--	 demon backpack
		"9970",	--	 energy topaze
		"2157",	--	 gold nuget
		"40407",	--	star coins
		"12667",	--	 phoenix statue (ammo slot)
		"25380",	--	talent token
		"40857"	--	rich amulet
	}
	local reward = items[math.random(#items)]	
	local pos = getPlayerPosition(cid)
	local effectPositions = {
		{x = pos.x, y = pos.y - 3, z = pos.z},
		{x = pos.x, y = pos.y + 3, z = pos.z},
		{x = pos.x - 3, y = pos.y, z = pos.z},
		{x = pos.x + 3, y = pos.y, z = pos.z},
		{x = pos.x - 2, y = pos.y - 2, z = pos.z},
		{x = pos.x + 2, y = pos.y - 2, z = pos.z},
		{x = pos.x + 2, y = pos.y + 2, z = pos.z},
		{x = pos.x - 2, y = pos.y + 2, z = pos.z}
	}
	--local storage = PlayerStorageKeys.random_reward_box_count
	--local value = getPlayerStorageValue(cid, storage)
	if isPlayer(cid) then
		doPlayerAddItem(cid, reward, 1)
	--	setPlayerStorageValue(cid, storage, value + 1)
		doSendMagicEffect(getPlayerPosition(cid), 35)
		for _, ePos in ipairs(effectPositions) do
			doSendDistanceShoot(ePos, pos, 4)
        end
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations, you have found " .. getItemNameById(reward) .. " in your present.")
    	doRemoveItem(item.uid, 1)
    end
	return true
end
