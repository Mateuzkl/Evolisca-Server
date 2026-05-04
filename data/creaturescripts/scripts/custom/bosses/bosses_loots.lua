local config = {
	loots_container_id = 40972,
	loots_rate = 1,
	extra_loot_rate_from_potion = 1,
	-- bosses
	["Infectanus"] = {
		mc_check = true,
		SendToDepot = true,
		loots = {	-- item, chance, count
			{2160, 100, 25},	-- crystal coin
			{40407, 10, 1},	-- star coins
			{25380, 1, 1},	-- talent token
			{41048, 1, 1},	-- upgrade stone
			{22726, 5, 1},	-- ursagrodon mount
			{8865, 1, 1} --dark lord's cape
		}
	},
	["Ward Barbarian"] = {
		mc_check = true,
		SendToDepot = true,
		loots = {	-- item, chance, count
			{2160, 100, 25},	-- crystal coin
			{40407, 10, 2},	-- star coins
			{25380, 1, 1},	-- talent token
			{41048, 1, 1},	-- upgrade stone
			{22726, 5, 1},	-- ursagrodon mount
			{15490, 1, 1}	-- grasshopper legs
		}
	},
	["Ethershreck"] = {
		mc_check = true,
		SendToDepot = true,
		loots = {	-- item, chance, count
			{2160, 100, 25},	-- crystal coin
			{40407, 10, 2},	-- star coins
			{41197, 10, 1},	-- infinity potion
			{25380, 1, 1},	-- talent token
			{15434, 10, 1},	-- Soul Pearl
			{41048, 1, 1},	-- upgrade stone 
			{22726, 5, 1},	-- ursagrodon mount
			{41060, 1, 1},	-- outfit doll
			{6433, 1, 1}	-- necromancer shield
		}
	},
	["Dracola"] = {
		mc_check = true,
		SendToDepot = true,
		loots = {	-- item, chance, count
			{2160, 100, 25},	-- crystal coin
			{40407, 10, 2},	-- star coins
			{25380, 1, 1},	-- talent token
			{41048, 1, 1},	-- upgrade stone
			{15434, 10, 1},	-- Soul Pearl
			{22726, 10, 1},	-- ursagrodon mount
			{41197, 10, 1},	-- infinity potion
			{7385, 1, 1},	-- crimson sword
			{25523, 1, 1},	-- warsinger bow
			{8926, 10, 1},	-- demonwing axe
			{7410, 10, 1},	-- attunement staff
			{2131, 10, 1},	-- yalahari amulet
			{41298, 1, 1}	-- wings doll
		}
	},
	["Actors Power"] = {
		mc_check = true,
		SendToDepot = true,
		loots = {	-- item, chance, count
			{2160, 100, 25},	-- crystal coin
			{40407, 10, 2},	-- star coins
			{22726, 10, 1},	-- ursagrodon mount
			{15434, 10, 1},	-- Soul Pearl
			{25380, 1, 1},	-- talent token
			{41197, 10, 1},	-- infinity potion 
			{41046, 1, 1},	-- remove upgraded stone
			{41241, 1, 1},	-- Boss Raid Parchment
			{41051, 1, 1},	-- super upgrade stone
			{25523, 1, 1},	-- warsinger bow
			{7385, 1, 1},	-- crimson sword
			{8926, 10, 1},	-- demonwing axe
			{7410, 10, 1},	-- attunement staff
			{2131, 10, 1},	-- yalahari amulet
			{41298, 1, 1}	-- wings doll
		}
	},
	["Ancient Fungus"] = {
		mc_check = true,
		SendToDepot = true,
		loots = {	-- item, chance, count
			{2160, 100, 25}, -- crystal coin
			{40407, 10, 5},	-- star coins
			{25380, 1, 1},	-- talent token
			{15434, 10, 1},	-- Soul Pearl
			{41197, 10, 1},	-- infinity potion
			{41046, 1, 1},	-- remove upgraded stone
			{7385, 1, 1},	-- crimson sword
			{41051, 1, 1},	-- super upgrade stone
			{41241, 1, 1},	-- Boss Raid Parchment
			{9955, 1, 1},	-- vampiric crest (ammo slot)
			{41294, 1, 1},	-- aura doll 
			{36510, 1, 1}	-- mount doll
		}
	}
}

function fairShare(deathList)
	local killers, fairKillers = {}, {}
	
	for _, killer in pairs(deathList) do
		if isPlayer(killer) then
			local name = getCreatureName(killer)
			local ip = getPlayerIp(killer)
			killers[ip] = killers[ip] or {}
			killers[ip][name] = killers[ip][name] or getPlayerLevel(killer)
		end
	end

	for ip, t in pairs(killers) do
		local highestLevel, highestPlayer = 0, ""

		for player, level in pairs(killers[ip]) do
			if level > highestLevel then
				highestLevel = level
				highestPlayer = player
			end
		end	
		
		fairKillers[#fairKillers+1] = highestPlayer
	end

	return fairKillers	
end

function onDeath(cid, corpse, deathList, lastHitKiller, mostDamageKiller)

	local boss = config[getCreatureName(cid)]
	local fairList, dmgCheck = {}, false

	if boss then
		if boss.mc_check == true then
			fairList = fairShare(deathList)
			dmgCheck = true
		else
			fairList = deathList
		end

		for i = 1, #fairList do
			local looters = dmgCheck and getPlayerByName(fairList[i]) or fairList[i]
			local loots_container = doCreateItemEx(config.loots_container_id, 1)
			local lootmsg = {}
			
			for x = 1,#boss.loots do
				
				local chance = boss.loots[x][2] + (getPlayerStorageValue(cid, PlayerStorageKeys.player_luck)/2)

				if dmgCheck and chance ~= 100 then
					chance = chance * ((100 - ((x - 1) * 5)) / 100)
				end

				if getPlayerStorageValue(looters, PlayerStorageKeys.loot_potion_time) >= os.time() then
					chance  = chance * config.loots_rate + (config.extra_loot_rate_from_potion)				
				else
					chance = (chance * config.loots_rate)
				end
				
				if chance >= math.random(1, 100) then
			local itemid = boss.loots[x][1]
            local count = boss.loots[x][3] or 1 -- default count is 1 if not specified
            local randomNumber = math.floor(math.random(1, count))
            local itemname = getItemNameById(itemid)
            local itemmsg = randomNumber > 1 and (randomNumber.." x "..itemname) or itemname
                    table.insert(lootmsg, itemmsg)
                    doAddContainerItem(loots_container, boss.loots[x][1],randomNumber)	
        end
    end

    if (getContainerItem(loots_container, 0).uid > 0) then
    if boss.SendToDepot then
        doPlayerSendMailByName(getCreatureName(looters), loots_container, 2) -- send to depot
    else
    	doPlayerAddItemEx(looters, loots_container, true)
    end
    	doPlayerSendChannelMessage(looters, '', "Congratulations for defeating "..getCreatureName(cid)..", please check your backpack to find your loots.", TALKTYPE_CHANNEL_W, 10)
    else
    	doPlayerSendChannelMessage(looters, '', "You defeated "..getCreatureName(cid).." but there is no loot.", TALKTYPE_CHANNEL_W, 10)
    end

    if #lootmsg > 0 then
    	lootmsg = table.concat(lootmsg, ", ")
    	lootmsg = lootmsg:gsub(", ([^,]+)$", " and %1")
    	doPlayerSendChannelMessage(looters, '', "You have looted: " .. lootmsg .. ".", TALKTYPE_CHANNEL_W, 10)
    end

end
end

return true
end
