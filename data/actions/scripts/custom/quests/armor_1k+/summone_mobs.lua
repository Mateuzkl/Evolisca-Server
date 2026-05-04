local config = {
	storage = PlayerStorageKeys.amulet_1k_access_boss,
	storage_bosses = PlayerStorageKeys.armor_1k_access_check,
	storage_quest_done = PlayerStorageKeys.amulet_1k_quest_check
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
   if getPlayerStorageValue(cid, config.storage_bosses) >= 5 then
 doTeleportThing(cid, {x = 2033, y = 274, z = 5})
    doGratz(cid)
   	return true
   end


	if isPlayer(cid) then
			if item.actionid == 40179 and getPlayerStorageValue(cid, config.storage_bosses) <= 0 then
				setPlayerStorageValue(cid, config.storage_bosses, 1)
				local boss = {"Elite Ice Dragon", "Elite Ice Witch", "Elite Yeti"}
				for i = 1, 3 do
				local boss_Pos = {x = math.random(1953, 1963), y = math.random(156, 159), z = 5}
				doCreateMonster(boss[math.random(1, #boss)], boss_Pos, true, false, false)
			end
			doGratz(cid)
	---*************************************************************************************************
			elseif item.actionid == 40180 and getPlayerStorageValue(cid, config.storage_bosses) == 1 then
				local boss = {"Elite Ice Dragon", "Elite Ice Witch", "Elite Yeti"}
				for i = 1, 3 do
				local boss_Pos = {x = math.random(1962, 1970), y = math.random(197, 204), z = 5}
				doCreateMonster(boss[math.random(1, #boss)], boss_Pos, true, false, false)
			end
				setPlayerStorageValue(cid, config.storage_bosses, 2)
				doGratz(cid)
	---*************************************************************************************************		
			elseif item.actionid == 40181 and getPlayerStorageValue(cid, config.storage_bosses) == 2 then
				local boss = {"Elite Ice Dragon", "Elite Ice Witch", "Elite Yeti"}
				for i = 1, 3 do
				local boss_Pos = {x = math.random(1963, 1974), y = math.random(222, 226), z = 5}
				doCreateMonster(boss[math.random(1, #boss)], boss_Pos, true, false, false)
			end
				setPlayerStorageValue(cid, config.storage_bosses, 3)
				doGratz(cid)
	---*************************************************************************************************		
			elseif item.actionid == 40182 and getPlayerStorageValue(cid, config.storage_bosses) == 3 then
				local boss = {"Elite Ice Dragon", "Elite Ice Witch", "Elite Yeti"}
				for i = 1, 3 do
				local boss_Pos = {x = math.random(1949, 1957), y = math.random(277, 283), z = 5}
				doCreateMonster(boss[math.random(1, #boss)], boss_Pos, true, false, false)
			end
				setPlayerStorageValue(cid, config.storage_bosses, 4)
		    doGratz(cid)
	---*************************************************************************************************		
			elseif item.actionid == 40183 and getPlayerStorageValue(cid, config.storage_bosses) == 4 then
				local boss = {"Elite Ice Dragon", "Elite Ice Witch", "Elite Yeti"}
				for i = 1, 3 do
				local boss_Pos = {x = math.random(1986, 1999), y = math.random(218, 226), z = 5}
				doCreateMonster(boss[math.random(1, #boss)], boss_Pos, true, false, false)
			end
				setPlayerStorageValue(cid, config.storage_bosses, 5)
				doGratz(cid)	
			end
	end
	return true
end
