BLUE_STONE = 1354
RED_STONE = 1355
NO_STONE = 0

local function getStoneFromPos(pos)
	local tmp = getTileItemById(pos, BLUE_STONE)
	if(tmp and tmp.uid > 0) then
		return tmp
	end

	tmp = getTileItemById(pos, RED_STONE)
	if(tmp and tmp.uid > 0) then
		return tmp
	end

	return nil
end

function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then 
		return false
	end

	if(getTileInfo(position).creatures > 1) then
		doTeleportThing(cid, {x = position.x, y = position.y - 1, z = position.z}, true)
		return true
	end

	local stones = {{x = 1027, y = 1335, z = 5}, {x = 1027, y = 1336, z = 5}, {x = 1027, y = 1337, z = 5}, {x = 1027, y = 1338, z = 5}}

	local finalMove = true
	local finals = {{x = 1025, y = 1339, z = 5}, {x = 1029, y = 1339, z = 5}, {x = 1031, y = 1340, z = 5}}
	for _, fPos in ipairs(finals) do
		local creature = getTopCreature(fPos)
		if(not creature or creature.uid == 0) then
			finalMove = false
		end
	end

	if(finalMove) then
		for i, stonePos in ipairs(stones) do
			local stone = getStoneFromPos(stonePos)
			if(stone ~= nil) then
				doRemoveItem(stone.uid, 1)
				doSendMagicEffect(stonePos, CONST_ME_POFF)
			end
		end
	end
	
	--( +1, +3(!!), +6(!!), -1, +7, -3(!!), +5(!!))
	local puzzle = {
		[15049] = {stones[1]}, --1
		[15050] = {stones[2]},
		[15051] = {stones[1], stones[2]}, --3
		[15052] = {stones[3]},
		[15053] = {stones[4]}, --5
		[15054] = {stones[3], stones[2]}, --6
		[15055] = {stones[3], stones[4]} --7
	}

	local riddle = puzzle[item.actionid]
	if(not riddle) then
		local tmp = math.random(15049, 15055)
		riddle = puzzle[tmp]
		doSetStorage("bastionRand", tmp)
	end

	if(riddle) then
		for i, stonePos in ipairs(riddle) do
			local stone = getStoneFromPos(stonePos)
			if(stone == nil) then
				return true
			elseif(stone.itemid == BLUE_STONE) then
				doTransformItem(stone.uid, RED_STONE, 1)
			elseif(stone.itemid == RED_STONE) then
				doRemoveItem(stone.uid, 1)
			end

			doSendDistanceShoot(position, stonePos, CONST_ANI_ENERGY)
			doSendMagicEffect(stonePos, CONST_ME_REDMAGIC)
		end
	end

	doSendMagicEffect(thingPos(cid), CONST_ME_BLUEMAGIC)	
	return true
end

function onStepOut(cid, item, pos, lastPosition, fromPosition, toPosition, actor)
	if(not isPlayer(cid)) then 
		return false
	end

	if(getTileInfo(pos).creatures > 0) then
		doTeleportThing(cid, {x = pos.x, y = pos.y - 1, z = pos.z}, true)
		return true
	end

	local stones = {{x = 1027, y = 1335, z = 5}, {x = 1027, y = 1336, z = 5}, {x = 1027, y = 1337, z = 5}, {x = 1027, y = 1338, z = 5}}

	local amount = 0
	for i, stonePos in ipairs(stones) do
		local stone = getStoneFromPos(stonePos)
		if(stone == nil) then
			amount = amount + 1
		end
	end

	if(amount == 4) then
		for i, stonePos in ipairs(stones) do
			local stone = getStoneFromPos(stonePos)
			if(stone == nil) then
				doCreateItem(RED_STONE, 1, stonePos)
			end
		end		
	end

	--( +1, +3(!!), +6(!!), -1, +7, -3(!!), +5(!!))
	local puzzle = {
		[15049] = {stones[1]}, --1
		[15050] = {stones[2]},
		[15051] = {stones[1], stones[2]}, --3
		[15052] = {stones[3]},
		[15053] = {stones[4]}, --5
		[15054] = {stones[3], stones[2]}, --6
		[15055] = {stones[3], stones[4]} --7
	}

	local riddle = puzzle[item.actionid]
	if(not riddle) then
		local tmp = getStorage("bastionRand")
		if(tmp >= 15049 and tmp <= 15055) then
			riddle = puzzle[tmp]
			doSetStorage("bastionRand", 0)
		end
	end

	if(riddle) then
		for i, stonePos in ipairs(riddle) do
			local player = getTopCreature(stonePos)
			if(player and player.uid > 0) then
				doSendMagicEffect(stonePos, CONST_ME_TELEPORT)
				doTeleportThing(player.uid, {x = 1027, y = 1334, z = 5})
				doSendMagicEffect({x = 1027, y = 1334, z = 5}, CONST_ME_TELEPORT)
			end

			local stone = getStoneFromPos(stonePos)
			if(stone == nil) then
				doCreateItem(RED_STONE, 1, stonePos)			
			elseif(stone.itemid == RED_STONE) then
				doTransformItem(stone.uid, BLUE_STONE, 1)
			end

			doSendDistanceShoot(stonePos, pos, CONST_ANI_ENERGY)
			doSendMagicEffect(stonePos, CONST_ME_WHITEMAGIC)
		end
	end

	return true
end