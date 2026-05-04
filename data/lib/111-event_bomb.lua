local test = false
local ITEM_BLOCK = 10755
local ITEM_BOMB = 10571
local ITEM_BARREL = 9468
local ITEM_BONUS_1 = 10787
local ITEM_BONUS_2 = 10778
local ITEM_BONUS_3 = 4184

local function getBombEventArea()
	local bombNotBlockedTiles = {}
	local corner = {x = 630, y = 610, z = 7}
	for i = corner.x, 659 do
		for j = corner.y, 636 do
			local pos = {x=i, y=j, z=7}
			local item = getTileItemById(pos, ITEM_BLOCK)
			if(not item or not item.uid or item.uid <= 0) then
				table.insert(bombNotBlockedTiles, pos)
			end
		end
	end
	return bombNotBlockedTiles
end

local function doCleanBombermans()
	local monster = getCreatureByName("Bomberman")
	if((monster ~= nil) and (isMonster(monster))) then
		doRemoveCreature(monster)
		addEvent(doCleanBombermans, 500)
	end
	return true
end

local function doCleanBombArea()
	local bombNotBlockedTiles = getBombEventArea()
	for _, pos in ipairs(bombNotBlockedTiles) do
		local item = getTileItemById(pos, ITEM_BARREL)
		if(item.uid > 0) then
			doRemoveItem(item.uid)
		end
		item = getTileItemById(pos, ITEM_BONUS_1)
		if(item.uid > 0) then
			doRemoveItem(item.uid)
		end
		item = getTileItemById(pos, ITEM_BONUS_2)
		if(item.uid > 0) then
			doRemoveItem(item.uid)
		end
		item = getTileItemById(pos, ITEM_BONUS_3)
		if(item.uid > 0) then
			doRemoveItem(item.uid)
		end
	end
	return true
end

local function doCleanBombTile(pos)
	local item = getTileItemById(pos, ITEM_BARREL)
	if(item.uid > 0) then
		doRemoveItem(item.uid)
	end
	item = getTileItemById(pos, ITEM_BONUS_1)
	if(item.uid > 0) then
		doRemoveItem(item.uid)
	end
	item = getTileItemById(pos, ITEM_BONUS_2)
	if(item.uid > 0) then
		doRemoveItem(item.uid)
	end
	item = getTileItemById(pos, ITEM_BONUS_3)
	if(item.uid > 0) then
		doRemoveItem(item.uid)
	end
	return true
end

local function doPlaceBarrels()
	local bombNotBlockedTiles = getBombEventArea()
	local players = doCreateList(92051, 7) --== 15110
	local players_count = 0
	if(players) then
		players_count = table.getn(players)
	end

	local bonuses = players_count * 5
	if(bonuses < 30) then
		bonuses = 30
	end

	local which_bonuses = {}
	for k = 1, #bombNotBlockedTiles do
		which_bonuses[k] = false
	end

	if(bonuses > 0) then
		while(bonuses > 0) do
			which_bonuses[math.random(1, #bombNotBlockedTiles)] = true
			bonuses = bonuses - 1
		end
	end

	local i = 1
	local bonuses_types = {ITEM_BONUS_1, ITEM_BONUS_2, ITEM_BONUS_3}
	for _, pos in ipairs(bombNotBlockedTiles) do
		if(which_bonuses[i] == true) then
			doCreateItem(bonuses_types[math.random(1,3)], 1, pos)
		else
			doCreateItem(ITEM_BARREL, 1, pos)
		end
		i = i + 1
	end	
	return true
end

local function doShowExplosionRange(boom_pos)
	if (getTileItemById(boom_pos, ITEM_BLOCK).uid > 0) then
		return false
	end
	doSendMagicEffect(boom_pos, CONST_ME_MAGIC_RED)
	return true
end

local function doIncreaseBombRange(cid)
	local range_now = getCreatureStorage(cid, 92052) + 1  --=15282
	if(range_now >= 6) then
		return false
	end
	doCreatureSetStorage(cid, 92052, range_now)  --=15282
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your bombs range was increased!")
	return true
end

local function doDesreaseBombCooldown(cid)
	local cooldown_now = getCreatureStorage(cid, 92053) + 1 --=15283
	if(cooldown_now >= 2) then
		return false
	end
	doCreatureSetStorage(cid, 92053, cooldown_now) --=15283
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can place bombs faster now!")
	return true
end

local function doDesreaseExplosionTime(cid)
	local cooldown_now = getCreatureStorage(cid, 92054) + 1 --=15284
	if(cooldown_now >= 2) then
		return false
	end
	doCreatureSetStorage(cid, 92054, cooldown_now) --=15284
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your bombs now explode faster!")
	return true
end

function onBombCreature(target, caster)	
	if(target and isPlayer(target)) then
		doCreatureSetStorage(target, 92051, 0) --== 15110
		doTeleportToTemple(target)		

		local list = doCreateList(92051, 7) --== 15110
		local players_count = 0
		if(list == false) then --stop event, no winner
			stop = true
		else
			players_count = table.getn(list)
		end
		
		local dot = "."
		if isPlayer(caster) then
			dot = " by "..getCreatureName(caster).."."
			if(getCreatureName(caster) == getCreatureName(target)) then
				dot = " by yourself."
			end
		end		

		if(players_count == 1) then --this one second place
			doPlayerAddItem(target, 40868, 3)
			if(not caster) then
				doPlayerSendTextMessage(target, MESSAGE_EVENT_ADVANCE, "You was kicked from event by Bomberman, however you received 2 event tokens for second place.")
				doSendEventMessage(getCreatureName(target).." was kicked by Bomberman and received 2 event tokens for second place.")
			else
				doPlayerSendTextMessage(target, MESSAGE_EVENT_ADVANCE, "You was kicked from event"..dot..", however you received 2 event tokens for second place.")
				if(dot == " by yourself.") then
					doSendEventMessage(getCreatureName(target).." suicided and received 2 event tokens for second place.")
				else
					doSendEventMessage(getCreatureName(target).." was kicked "..dot.." and received 2 event tokens for second place.")
				end
			end
		else
			if(not caster) then
				doPlayerSendTextMessage(target, MESSAGE_EVENT_ADVANCE, "You was kicked from event by Bomberman.")
				doSendEventMessage(getCreatureName(target).." was kicked by Bomberman.")
			else
				doPlayerSendTextMessage(target, MESSAGE_EVENT_ADVANCE, "You was kicked from event"..dot)
				if(dot == " by yourself.") then
					doSendEventMessage(getCreatureName(target).." suicided.")
				else
					doSendEventMessage(getCreatureName(target).." was kicked "..dot)
				end
			end
		end		

		doCheckForFinishBombermanEvent()
	end
	return true
end

local function doExplosion(boom_pos, cid)
	if (getTileItemById(boom_pos, ITEM_BLOCK).uid > 0) then
		return false
	end
	local barrel = getTileItemById(boom_pos, ITEM_BARREL)
	if(barrel.uid > 0) then
		doRemoveItem(barrel.uid)		
	end
	local bonuses_types = {ITEM_BONUS_1, ITEM_BONUS_2, ITEM_BONUS_3}
	for i = 1, #bonuses_types do
		local bonus = getTileItemById(boom_pos, bonuses_types[i])
		if(bonus.uid > 0) then
			--apply bonus
			if(isPlayer(cid)) then
				local which_bonus = math.random(1,3)
				if(which_bonus == 1) then --range
					doIncreaseBombRange(cid)
				elseif(which_bonus == 2) then
					if(not doDesreaseBombCooldown(cid)) then
						doIncreaseBombRange(cid)
					end
				else
					if(not doDesreaseExplosionTime(cid)) then
						doIncreaseBombRange(cid)
					end
				end
			end
			--apply bonus
			doRemoveItem(bonus.uid)
		end
	end

	local player = getTopCreature(boom_pos)
	if(isPlayer(player.uid)) then --exit event, watch if thats winner, etc.
		onBombCreature(player.uid, cid)		
	elseif(isCreature(player.uid)) then
		doSendMagicEffect(boom_pos, CONST_ME_TELEPORT)
		doRemoveCreature(player.uid)
	end

	doSendMagicEffect(boom_pos, CONST_ME_FIREAREA)
	return true
end

local function doShowBombTip(cid)
	if(not isPlayer(cid)) then
		return false
	end

	local pos = thingPos(cid)
	local range = getCreatureStorage(cid, 92052)  --=15282
	
	for i = 1, range do
		local boom_pos = {x=pos.x, y=pos.y+i, z=pos.z} 
		local stop = doShowExplosionRange(boom_pos)
		if(stop == false) then
			break
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x, y=pos.y-i, z=pos.z} 
		local stop = doShowExplosionRange(boom_pos)
		if(stop == false) then
			break
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x+i, y=pos.y, z=pos.z} 
		local stop = doShowExplosionRange(boom_pos)
		if(stop == false) then
			break
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x-i, y=pos.y, z=pos.z} 
		local stop = doShowExplosionRange(boom_pos)
		if(stop == false) then
			break
		end
	end
	return true
end

local function doExplodeBomb(pos, cid)
	local bomb = getTileItemById(pos, ITEM_BOMB)
	if(bomb.uid > 0) then
		doRemoveItem(bomb.uid)
	end
	local range = isPlayer(cid) and getCreatureStorage(cid, 92052) or 1  --=15282
	doExplosion(pos, cid)
	
	for i = 1, range do
		local boom_pos = {x=pos.x, y=pos.y+i, z=pos.z} 
		local stop = doExplosion(boom_pos, cid)
		if(stop == false) then
			break
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x, y=pos.y-i, z=pos.z} 
		local stop = doExplosion(boom_pos, cid)
		if(stop == false) then
			break
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x+i, y=pos.y, z=pos.z} 
		local stop = doExplosion(boom_pos, cid)
		if(stop == false) then
			break
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x-i, y=pos.y, z=pos.z} 
		local stop = doExplosion(boom_pos, cid)
		if(stop == false) then
			break
		end
	end
	return true
end

local function doBombTick(pos, count, cid)
	if(count ~= 0) then
		addEvent(doBombTick, 1000, pos, count - 1, cid)
		doSendAnimatedText(pos, count, COLOR_RED)
	else
		doExplodeBomb(pos, cid)
	end
	return true
end

function doCheckForFinishBombermanEvent()
	--check for reward
	local list = doCreateList(92051, 7) --== 15110
	local stop = false
	local winner = false
	if(list == false) then --stop event, no winner
		stop = true
	end
	local players_count = 0
	if(not stop) then
		players_count = table.getn(list)
	end
	if(players_count == 1) then -- stop event, winner
		stop = true
		winner = true
	elseif(players_count <= 0) then
		stop = true
	end
	if(stop) then
		if(winner) then
			local winner_id = list[1]
			local how_much = 6
			if(isPlayer(winner_id)) then
				doCreatureSetStorage(winner_id, 92051, 0) --== 15110
				doTeleportToTemple(winner_id)				
				doPlayerAddItem(winner_id, 40868, how_much)	
				local chance = math.random(1,100)
				if(not canPlayerRideMount(winner_id, 169)) then		
			    if(chance < 5) then
				doPlayerAddMount(winner_id, 169)
				doGratz(winner_id)
				addAttributePoint(winner_id)
				addAttributePoint(winner_id)
				addAttributePoint(winner_id)
				doPlayerSendTextMessage(winner_id, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Coral Rhea mount!")
			  end
            end  
            if(not canPlayerWearOutfitId(cid,22, 3)) then		
			    if(chance < 5) then
				doGratz(winner_id)
				doPlayerAddItem(winner_id, 10127, 1)
				doPlayerSendTextMessage(winner_id, MESSAGE_INFO_DESCR, "Congratulations! You have get golden warrior trophy!")
			  end
            end
            if(chance < 5) then
            	doGratz(winner_id)
				addAttributePoint(winner_id)
				doPlayerSendTextMessage(winner_id, MESSAGE_INFO_DESCR, "Congratulations! You have win 1 talent point!")
			end
			--[[if getPlayerLevel(winner_id) >= 1000 and getPlayerLevel(winner_id) < 2000 then
                doPlayerAddLevel(winner_id, 5)
            elseif getPlayerLevel(winner_id) >= 2000 and getPlayerLevel(winner_id) < 3000 then
                doPlayerAddLevel(winner_id, 3)
            elseif getPlayerLevel(winner_id) >= 3000 then
                doPlayerAddLevel(winner_id, 1)
            end]]
			end
			doSendEventMessage("Bomberman event has been finished! "..getCreatureName(winner_id).." won the event and received "..how_much.." event tokens!")
			doBroadcastMessage("Bomberman event has been finished! "..getCreatureName(winner_id).." won the event and received "..how_much.." event tokens!")
		end
		doSetStorage(13742, 0) -- event not started  -==11001
		doSetStorage(13743, 0) --bomberman not started -== 10056
		doCleanBombermans()
	end

	return true
end

function doPlaceBomb(cid)
	if(isPlayer(cid)) then
		local bomb = doCreateItem(ITEM_BOMB, 1, thingPos(cid))
		doShowBombTip(cid)
		local ticks = getCreatureStorage(cid, 92054) --=15284
		doBombTick(thingPos(cid), (5 - ticks), cid)
	end
	return true
end

local function doPreparePosition(pos)
	local barrel = getTileItemById(pos, ITEM_BARREL)
	if(barrel.uid > 0) then
		doRemoveItem(barrel.uid)		
	end
	barrel = getTileItemById(pos, ITEM_BONUS_1)
	if(barrel.uid > 0) then
		doRemoveItem(barrel.uid)
	end
	barrel = getTileItemById(pos, ITEM_BONUS_2)
	if(barrel.uid > 0) then
		doRemoveItem(barrel.uid)
	end
	barrel = getTileItemById(pos, ITEM_BONUS_3)
	if(barrel.uid > 0) then
		doRemoveItem(barrel.uid)
	end
		
	local range = 2
	for i = 1, range do
		local boom_pos = {x=pos.x, y=pos.y+i, z=pos.z} 
		barrel = getTileItemById(boom_pos, ITEM_BARREL)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)		
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_1)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_2)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_3)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x, y=pos.y-i, z=pos.z} 
		barrel = getTileItemById(boom_pos, ITEM_BARREL)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)		
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_1)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_2)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_3)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x+i, y=pos.y, z=pos.z} 
		barrel = getTileItemById(boom_pos, ITEM_BARREL)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)		
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_1)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_2)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_3)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
	end
	
	for i = 1, range do
		local boom_pos = {x=pos.x-i, y=pos.y, z=pos.z} 
		barrel = getTileItemById(boom_pos, ITEM_BARREL)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)		
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_1)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_2)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
		barrel = getTileItemById(boom_pos, ITEM_BONUS_3)
		if(barrel.uid > 0) then
			doRemoveItem(barrel.uid)
		end
	end
	return true
end

local function canPlaceBombermanHere(pos)
	local specs = getSpectators(pos, 3, 3, false)
	if(specs and #specs > 0) then
		for _, pid in ipairs(specs) do
			if(isPlayer(pid)) then
				return false
			end
		end
	end
	return true
end

local function doSpawnBombermans()
	if(getStorage(13743) == 2) then --== 10056
		local positions = {{x = 630, y = 610, z = 7}, {x = 630, y = 636, z = 7}, {x = 659, y = 610, z = 7}, {x = 659, y = 636, z = 7}, {x = 659, y = 623, z = 7}, {x = 630, y = 622, z = 7}, {x = 645, y = 610, z = 7}, {x = 643, y = 636, z = 7}}
	 	for i = 1, math.random(1, #positions) do
	 		local pos = positions[math.random(1, #positions)]
	 		if(canPlaceBombermanHere(pos)) then
	 			doCleanBombTile(pos)
				doCleanBombTile({x = pos.x + 1, y = pos.y, z = pos.z})
				doCleanBombTile({x = pos.x - 1, y = pos.y, z = pos.z})
				doCleanBombTile({x = pos.x, y = pos.y + 1, z = pos.z})
				doCleanBombTile({x = pos.x, y = pos.y - 1, z = pos.z})
				doCreateMonster("bomberman", pos, false, false, false)
	 		end
	 	end
	 	addEvent(doSpawnBombermans, 60*1000)
	end
	return true
end

local function doBombEventStart()
	local players = doCreateList(92051, 7) --== 15110
	local min_players = 4
	if(test) then
		min_players = 2
	end
	local players_count = 0
	if(players) then
		players_count = table.getn(players)
	end
	if(players_count < min_players) then -- cancel event
		doSetStorage(13742, 0) -- event not started -==11001
		doSetStorage(13743, 0) --bomberman not started --== 10056
		if(players_count > 0) then
			for i = 1, players_count do
				if(isPlayer(players[i])) then
					doCreatureSetStorage(players[i], 92051, 0) --== 15110
					doTeleportToTemple(players[i])
				end
			end
		end
		return doSendEventMessage("Bomberman Event was canceled. Not enought players to start.")
	end
	--we got players, lets start event.
	doSetStorage(13743, 2) -- event in progress --== 10056
	doCleanBombArea()
	doCleanBombermans()
	doPlaceBarrels()

	local room_positions = {{x = 630, y = 610, z = 7}, {x = 630, y = 636, z = 7}, {x = 659, y = 610, z = 7}, {x = 659, y = 636, z = 7}, {x = 659, y = 623, z = 7}, {x = 630, y = 622, z = 7}, {x = 645, y = 610, z = 7}, {x = 643, y = 636, z = 7}}
	local room = 1
	for _, pid in ipairs(players) do
		if(isPlayer(pid)) then
			if(room <= #room_positions) then
				doPreparePosition(room_positions[room])
				doTeleportThing(pid, room_positions[room], false, true)
				room = room + 1
				doCreatureSetStorage(pid, 92052, 1) --default range  --=15282
				doCreatureSetStorage(pid, 92053, 0) --default cd  --=15283
				doCreatureSetStorage(pid, 92054, 0) --default cd bomb --=15284
				doSetFixedSpeed(pid, 700)
			else
				doCreatureSetStorage(pid, 92051, 0) --== 15110
				doTeleportToTemple(pid)
				print('WARNING S!too much ppls in bomberman')
			end
		end
	end
	local monsters_spawns = {{x = 641, y = 618, z = 7}, {x = 647, y = 618, z = 7}, {x = 640, y = 626, z = 7}, {x = 650, y = 626, z = 7}}
	for _, pos in ipairs(monsters_spawns) do
		doCleanBombTile(pos)
		doCleanBombTile({x = pos.x + 1, y = pos.y, z = pos.z})
		doCleanBombTile({x = pos.x - 1, y = pos.y, z = pos.z})
		doCleanBombTile({x = pos.x, y = pos.y + 1, z = pos.z})
		doCleanBombTile({x = pos.x, y = pos.y - 1, z = pos.z})
		doCreateMonster("bomberman", pos, false, false, false)
	end
	addEvent(doSpawnBombermans, 60 * 1000)
	return true
end

local function doBombEventCount(count)
	if(count == 0) then
		doBombEventStart()
	else
		local list = doCreateList(92051, 7) --== 15110
		if(not list) then
			doBroadcastMessage("Bomberman event will be started in "..count.." minute"..(count == 1 and "" or "s")..". Write !joinEvent to join.")
			if(test) then
				addEvent(doBombEventCount, 1000*20, count -1)
			else
				addEvent(doBombEventCount, 1000*60, count -1)
			end
		else
			local players_count = table.getn(list)
			if(players_count >= 8) then
				doBombEventStart()
			else
				doBroadcastMessage("Bomberman event will be started in "..count.." minute"..(count == 1 and "" or "s")..". Write !joinEvent to join. "..players_count.." player"..(players_count == 1 and "" or "s").." have already joined!")
				addEvent(doBombEventCount, 1000*60, count -1)
			end
		end
	end
	return true
end

function doPrepareBombEventStart()
	local start = 5
	if(test) then
		start = 1
	end
	return doBombEventCount(start)
end

function doPrepareBombEvent()
	local bombNotBlockedTiles = getBombEventArea()
	local tile = nil
	for _, pos in ipairs(bombNotBlockedTiles) do
		tile = getTileThingByPos(pos)
		if(tile and tile.uid > 0) then
			doItemSetAttribute(tile.uid, "aid", 15415)
		end
	end
	return true
end
