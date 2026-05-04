local function createMonsters(mercsPoss, highPoss, highMages)
	for _, pos in ipairs(mercsPoss) do
		doCreateMonster("Bastion Warrior", pos, false, false, false)
		doSendMagicEffect(pos, CONST_ME_TELEPORT)
	end

	for _, pos in ipairs(highPoss) do
		doCreateMonster("Hessian", pos, false, false, false)
		doSendMagicEffect(pos, CONST_ME_TELEPORT)
	end

	for _, pos in ipairs(highMages) do
		doCreateMonster("Wise One", pos, false, false, false)		
		doSendMagicEffect(pos, CONST_ME_REDMAGIC)
	end

	--continue quest part
	local water = getTileItemById({x = 1054, y = 1335, z = 7}, 1378)
	if(not water or water.uid == 0) then
		doCreateItem(1378, 1, {x = 1054, y = 1335, z = 7})
		addEvent(safeRemove, 1000 * 60,  {x = 1054, y = 1335, z = 7}, 1378)
		addEvent(doSetStorage, 1000 * 60, "lastbastiontmp", 0)
	end

	water = getTileItemById({x = 1066, y = 1335, z = 7}, 1378)
	if(not water or water.uid == 0) then
		doCreateItem(1378, 1, {x = 1066, y = 1335, z = 7})
		addEvent(safeRemove, 1000 * 60,  {x = 1066, y = 1335, z = 7}, 1378)		
	end	
	
	return true
end

function onAddItem(moveItem, tileItem, position, cid)
	local helmetPoss = {{x = 1019, y = 1332, z = 5}, {x = 1020, y = 1332, z = 5}, {x = 1034, y = 1332, z = 5}, {x = 1035, y = 1332, z = 5}, {x = 1027, y = 1325, z = 5}}
	local helmetPieces = {2340, 2335, 2339, 2341, 2336}

	local guessed = 0
	for i = 1, 5 do
		local piece = getTileItemById(helmetPoss[i], helmetPieces[i])
		if(piece and piece.uid > 0) then
			guessed = guessed + 1
		end
	end

	if(guessed == 5) then
		local specs = getSpectators({x = 1027, y = 1335, z = 5}, 7, 5, false)
		local inside = 0
		if(specs and #specs > 0) then
			for _, pid in ipairs(specs) do
				if(isPlayer(pid)) then
					inside = inside + 1
				end
			end
		end

		if(inside >= 4) then --deny
			doSendMagicEffect(position, CONST_ME_POFF)
			return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "There is already a team inside the room, you need to wait.")
		else --tp inside
			for i = 1, 4 do
				local piece = getTileItemById(helmetPoss[i], helmetPieces[i])
				if(piece and piece.uid > 0) then
					doSendMagicEffect(helmetPoss[i], CONST_ME_BLUEMAGIC)
					doRemoveItem(piece.uid)
				end			
			end

			doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
			doTeleportThing(cid, {x = 1027, y = 1330, z = 5})
			doSendMagicEffect(thingPos(cid), CONST_ME_TELEPORT)
			doCreatureSetStorage(cid, "collectedHelmet", 1)
		end
	else
		doSendMagicEffect(position, CONST_ME_POFF)
	end

	return true
end
