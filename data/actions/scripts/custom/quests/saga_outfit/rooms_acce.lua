local config = {
	storage_bosses = PlayerStorageKeys.saga_outfit_check,
	storage_quest_done = PlayerStorageKeys.amulet_1k_quest_check
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
   if getPlayerStorageValue(cid, config.storage_bosses) >= 5 then
   	return true
   end

	if isPlayer(cid) then
local specs = getSpectators(thingPos(cid), 35, 35)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end


		if  not done then
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, 'clean the romm from monster first.')
    return false
end
					end
 
			if item.actionid == 40184 and getPlayerStorageValue(cid, config.storage_bosses) <= 0 then
			   local monsters = {"Saga"}
				local cPos = {x = math.random(260, 265), y = math.random(908, 908), z = 7}
				doCreateMonster(monsters[math.random(1, #monsters)], cPos, true, false, false)
				doGratz(cid)
				for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			if getPlayerStorageValue(pid, config.storage_bosses) <= 0 then
			setPlayerStorageValue(pid, config.storage_bosses, 1)
		end
	end
end
	---*************************************************************************************************
			elseif item.actionid == 40185 and getPlayerStorageValue(cid, config.storage_bosses) == 1 then
				local monsters = {"Saga"}
				local cPos = {x = math.random(403, 410), y = math.random(888, 892), z = 7}
				doCreateMonster(monsters[math.random(1, #monsters)], cPos, true, false, false)
				doGratz(cid)
				for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			if getPlayerStorageValue(pid, config.storage_bosses) == 1 then
			setPlayerStorageValue(pid, config.storage_bosses, 2)
		end
	end
	end
	---*************************************************************************************************		
			elseif item.actionid == 40186 and getPlayerStorageValue(cid, config.storage_bosses) == 2 then
				local monsters = {"Saga"}
				local cPos = {x = math.random(148, 153), y = math.random(1277, 1280), z = 8}
				doCreateMonster(monsters[math.random(1, #monsters)], cPos, true, false, false)
				doGratz(cid)
				for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			if getPlayerStorageValue(pid, config.storage_bosses) == 2 then
			setPlayerStorageValue(pid, config.storage_bosses, 3)
		end
	end
end
	---*************************************************************************************************		
			elseif item.actionid == 40187 and getPlayerStorageValue(cid, config.storage_bosses) == 3 then
				local monsters = {"Saga"}
				local cPos = {x = math.random(105, 109), y = math.random(1425, 1428), z = 8}
				doCreateMonster(monsters[math.random(1, #monsters)], cPos, true, false, false)
				doGratz(cid)	
				for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			if getPlayerStorageValue(pid, config.storage_bosses) == 3 then
			setPlayerStorageValue(pid, config.storage_bosses, 4)
		end
	end
end
			end
	end
	return true
end
