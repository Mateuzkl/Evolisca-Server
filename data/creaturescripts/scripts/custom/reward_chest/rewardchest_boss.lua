-- Sistema de recompensa criado por luanluciano93

dofile('data/lib/rewardchest.lua')

local function addRewardLoot(uid, bossName, tabela_reward)
	local money = math.random(10, 40)
	local msg = "The following items are available in your reward chest:"
	local chest = doCreateItemEx(21518) -- createMainItem

	doItemSetAttribute(chest, "description", "Reward System has kill the boss ".. bossName ..".")

	if table.maxn(tabela_reward) > 0 then
		for x = 1, table.maxn(tabela_reward) do
			local rand = math.random(100)
			if rand <= tabela_reward[x][3] then
				local count = math.random(1, tabela_reward[x][2])
				doAddContainerItem(chest, tabela_reward[x][1], count)
				msg = msg .. " ".. (count > 1 and count or "") .." "..getItemNameById(tabela_reward[x][1])..","
			end
		end
		doPlayerSendTextMessage(uid, MESSAGE_INFO_DESCR, msg .. " and ".. money .." platinum coins.")
	else
		doPlayerSendTextMessage(uid, MESSAGE_INFO_DESCR, msg .. " ".. money .." platinum coins.")
	end
	--print("DEBUG INFO:",getItemName(chest), isContainer(chest))
	doAddContainerItem(chest, 2152, money)
	doPlayerSendMailByName(getCreatureName(uid), chest, REWARDCHEST.town_id)

	local boss = REWARDCHEST.bosses[bossName]
	setPlayerStorageValue(uid, boss.storage, 0)
	doSendMagicEffect(getPlayerPosition(uid), CONST_ME_MAGIC_BLUE)
end

local function addLoot(tabela_loot, tabela_reward, all_loot)
	if table.maxn(tabela_loot) > 0 then
		if all_loot then
			for x = 1, table.maxn(tabela_loot) do
				table.insert(tabela_reward, tabela_loot[x])
			end
		else
			table.insert(tabela_reward, tabela_loot[math.random(table.maxn(tabela_loot))])
		end
	end

	return tabela_reward
end

local function getPlayersInRange(cid, storage)
	local players = {}
	local spectators = getSpectators(getThingPos(cid), 10, 10, false)
	for _, cidNear in pairs(spectators) do
		if isPlayer(cidNear) then
			if getPlayerStorageValue(cidNear, storage) > 0 then
				table.insert(players, cidNear)
			end
		end
	end
	return players
end


local function rewardChestSystem(cid, bossName, deathList)
	
	local boss = REWARDCHEST.bosses[bossName]
	--local players = getPlayersInRange(cid, boss.storage)
	local players = {}
	local it = 1
    for _,v in ipairs(deathList) do
        if type(v) ~= "string" and isPlayer(v) then
			players[it] = v
			it = it + 1
			setPlayerStorageValue(v, boss.storage, getCreatureDamageRatio(cid, v))
        end
    end
	table.sort(players, function(a, b) return getPlayerStorageValue(a, boss.storage) > getPlayerStorageValue(b, boss.storage) end)
	
	local percentage
	if isPlayer(players[1]) then
		percentage	= getPlayerStorageValue(players[1], boss.storage)
		--print("foundKiller")
	else
		percentage = 1
		--print("noPlayers")
	end
	
		for i = 1, table.maxn(players) do
		if isPlayer(players[i]) then
			local tabela_reward = {}
			local points = getPlayerStorageValue(players[1], boss.storage)
			if i == 1 then
				addLoot(boss.comum, tabela_reward, false)
				addLoot(boss.semi_rare, tabela_reward, false)
				addLoot(boss.rare, tabela_reward, false)
				addLoot(boss.always, tabela_reward, true)
			elseif i >= 2 and percentage >= math.ceil((percentage * 0.8)) then
				addLoot(boss.comum, tabela_reward, false)
				addLoot(boss.semi_rare, tabela_reward, false)
				addLoot(boss.rare, tabela_reward, false)
				addLoot(boss.very_hard, tabela_reward, false)
				addLoot(boss.always, tabela_reward, true)
			elseif percentage < math.ceil((percentage * 0.8)) and percentage >= math.ceil((percentage * 0.6)) then
				addLoot(boss.comum, tabela_reward, false)
				addLoot(boss.semi_rare, tabela_reward, false)
				addLoot(boss.rare, tabela_reward, false)
				addLoot(boss.always, tabela_reward, true)
			elseif percentage < math.ceil((percentage * 0.6)) and percentage >= math.ceil((percentage * 0.4)) then
				addLoot(boss.comum, tabela_reward, false)
				addLoot(boss.semi_rare, tabela_reward, false)
				addLoot(boss.always, tabela_reward, true)
			elseif percentage < math.ceil((percentage * 0.4)) and percentage >= math.ceil((percentage * 0.1)) then
				addLoot(boss.comum, tabela_reward, false)
				addLoot(boss.always, tabela_reward, true)
			end
		addRewardLoot(players[i], bossName, tabela_reward)
		end
	end
end

function onDeath(cid, corpse, deathList)
	local bossName = getCreatureName(cid):lower()
    local boss = REWARDCHEST.bosses[bossName]
    if boss then
        rewardChestSystem(cid, bossName, deathList)
		for _, pid in ipairs(deathList) do
			if isPlayer(pid) == true then
				if getCreatureStorage(pid, BOSS_COUNTER_STOR) == -1 then
					doCreatureSetStorage(pid, BOSS_COUNTER_STOR, 0)
				end
					doCreatureSetStorage(pid, BOSS_COUNTER_STOR, getCreatureStorage(pid, BOSS_COUNTER_STOR) + 1)
			end
	end

    end
    return true
end

