local function onSuccess(tileItem)
	if(tileItem.itemid == 2617) then
		doTransformItem(tileItem.uid, 2612, 1)
		--addEvent(doTransformItem, 1000 * 60 * 15, tileItem.uid, 2617, 1)
	elseif(tileItem.itemid == 2613) then
		doTransformItem(tileItem.uid, 2623, 1)
		--addEvent(doTransformItem, 1000 * 60 * 15, tileItem.uid, 2613, 1)
	end
	return true
end

local config = {
	{{x = 1040, y = 1345, z = 7}, {3080, 2821, 2966}, {x = 1042, y = 1344, z = 7}},
	{{x = 1041, y = 1345, z = 7}, {3086, 3087, 3088}, {x = 1043, y = 1344, z = 7}},
	{{x = 1048, y = 1345, z = 7}, {2876, 2877}, {x = 1046, y = 1344, z = 7}},
	{{x = 1049, y = 1345, z = 7}, {3095, 3096, 3097}, {x = 1047, y = 1344, z = 7}}
}

function onAddItem(moveItem, tileItem, position, cid)
	if(tileItem.actionid == 15457) then
		local positions = {{x = 1050, y = 1321, z = 7}, {x = 1051, y = 1321, z = 7}, {x = 1050, y = 1323, z = 7}, {x = 1051, y = 1323, z = 7}}
		if(moveItem.itemid == 7959) then
			local count = 0
			for _, pos in ipairs(positions) do
				local player = getTopCreature(pos)
				if(player and player.uid > 0) then
					count = count + 1
				end
			end

			if(count == 4) then
				doRemoveItem(moveItem.uid)
				for _, pos in ipairs(positions) do
					local player = getTopCreature(pos)
					if(player and player.uid > 0) then
						local tmp = thingPos(player.uid)
						doTeleportThing(player.uid, {x = tmp.x - 13, y = tmp.y, z = tmp.z})
					end
				end

				--place firlefanz if needed
				local positions = {{x = 1036, y = 1320, z = 6}, {x = 1036, y = 1321, z = 6}}
				count = 0
				for _, pos in ipairs(positions) do
					local firle = getTileItemById(pos, 7959)
					if(firle and firle.uid > 0) then
						count = count + 1
					end
				end

				if(count == 0) then
					doCreateItem(7959, 1, {x = 1036, y = 1320, z = 6})
				end
			else
				doSendMagicEffect(position, CONST_ME_BLUEMAGIC)
			end
		end
	else
		local guessed = 0
		for _, conPos in ipairs(config) do
			local thing = getThingfromPos({x = conPos[1].x, y = conPos[1].y, z = conPos[1].z, stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE})
			if(thing and thing.uid > 0 and isInArray(conPos[2], thing.itemid)) then
				guessed = guessed + 1
			end

			if(position.x == conPos[1].x and position.y == conPos[1].y and isInArray(conPos[2], moveItem.itemid)) then
				onSuccess(tileItem)
			end
		end

		if(guessed == 4) then
			for _, conPos in ipairs(config) do
				local thing = getThingfromPos({x = conPos[1].x, y = conPos[1].y, z = conPos[1].z, stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE})
				if(thing and thing.uid > 0 and isInArray(conPos[2], thing.itemid)) then
					doRemoveItem(thing.uid)
				end

				local wall = getTileItemById(conPos[3], 1498)
				if(wall and wall.uid > 0) then
					doSendMagicEffect(thingPos(wall.uid), CONST_ME_WHITEMAGIC)
					doRemoveItem(wall.uid)
				end
			end
			
		end
	end

	return true
end


function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	--check for other teams inside
	local pspecs = {}
	local specs = {}
	for zz = 5, 7 do
		specs =getSpectators({x = 1031, y = 1330, z = zz}, 12, 12, false)
		if(specs and #specs > 0) then
			for _, pid in ipairs(specs) do
				if(isPlayer(pid) and not isInArray(pspecs, pid)) then
					table.insert(pspecs, pid)
				end
			end
		end
	end

	for zz = 5, 7 do
		specs = getSpectators({x = 1055, y = 1330, z = zz}, 12, 12, false)
		if(specs and #specs > 0) then
			for _, pid in ipairs(specs) do
				if(isPlayer(pid) and not isInArray(pspecs, pid)) then
					table.insert(pspecs, pid)
				end
			end
		end
	end

	if(table.size(pspecs) >= 4) then --cant pass cuz already team inside
		doTeleportThing(cid, {x = position.x, y = position.y + 1, z = position.z})
		addEvent(doCreateItem, 50, 1498, position)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "There is already a team inside the castle, you need to wait until they out.")
	else --pass
		if(getPlayerItemCount(cid, 7959) > 0) then
			doPlayerRemoveItem(cid, 7959, getPlayerItemCount(cid, 7959))
		end

		--place firlefanz if needed TODO place books?
		local positions = {{x = 1036, y = 1320, z = 6}, {x = 1036, y = 1321, z = 6}}
		local count = 0
		for _, pos in ipairs(positions) do
			local firle = getTileItemById(pos, 7959)
			if(firle and firle.uid > 0) then
				count = count + 1
			end
		end

		if(count == 0) then
			doCreateItem(7959, 1, {x = 1036, y = 1320, z = 6})
		end

		doTeleportThing(cid, {x = position.x, y = position.y - 1, z = position.z})
		addEvent(doCreateItem, 50, 1498, position)
	end
	
	for _, conPos in ipairs(config) do
		if(position.x == conPos[3].x and position.y == conPos[3].y) then
			local thing = getTileItemById(conPos[1], 2612)
			if(thing and thing.uid > 0) then
				doSendMagicEffect(thingPos(thing.uid), CONST_ME_BLUEMAGIC)
				doTransformItem(thing.uid, 2617, 1)
			else
				thing = getTileItemById(conPos[1], 2623)
				if(thing and thing.uid > 0) then
					doSendMagicEffect(thingPos(thing.uid), CONST_ME_BLUEMAGIC)
					doTransformItem(thing.uid, 2613, 1)
				end
			end
		end
	end
	
	return true
end