local function displayInvTileEffect(pos)
	local skull = getTileItemById(pos, 5020)
	if(skull and skull.uid > 0) then
		doSendMagicEffect({x = 1054, y = 1335, z = 5}, CONST_ME_WHITEMAGIC)
		addEvent(displayInvTileEffect, 750, pos)
	else
		saveTransform({x = 1054, y = 1335, z = 5}, 460, 459)
	end
	return true
end

local function doSkullUsed(skull, turn)
	if(skull == 1) then
		local invTile = getTileItemById({x = 1054, y = 1335, z = 5}, 459)
		if(invTile and invTile.uid > 0) then			
			doTransformItem(invTile.uid, 460)
		end
	elseif(skull == 2) then
		if(turn == 1) then
			local positions = {{x = 1035, y = 1322, z = 6}, {x = 1036, y = 1322, z = 6}, {x = 1037, y = 1322, z = 6}, {x = 1038, y = 1322, z = 6}, {x = 1039, y = 1322, z = 6}, {x = 1040, y = 1322, z = 6}, {x = 1041, y = 1322, z = 6}}
			for _, pos in ipairs(positions) do
				local creature = getTopCreature(pos)
				if(creature and creature.uid > 0) then
					doSendDistanceShoot({x = 1031, y = 1322, z = 6}, pos, CONST_ANI_SMALLHOLY)
					doTargetCombatHealth(0, creature.uid, COMBAT_PHYSICALDAMAGE, -10000, -30000, CONST_ME_RITUAL)
					return true
				end
			end

			doSendDistanceShoot({x = 1031, y = 1322, z = 6}, {x = 1042, y = 1322, z = 6}, CONST_ANI_SMALLHOLY)
			addEvent(doSkullUsed, 450, 2, 2)
		elseif(turn == 2) then
			local positions = {{x = 1041, y = 1322, z = 6}, {x = 1040, y = 1322, z = 6}, {x = 1039, y = 1322, z = 6}, {x = 1039, y = 1321, z = 6}, {x = 1038, y = 1321, z = 6}, {x = 1037, y = 1321, z = 6}}
			for _, pos in ipairs(positions) do
				local creature = getTopCreature(pos)
				if(creature and creature.uid > 0) then
					doSendDistanceShoot({x = 1042, y = 1322, z = 6}, pos, CONST_ANI_SMALLHOLY)
					doTargetCombatHealth(0, creature.uid, COMBAT_PHYSICALDAMAGE, -10000, -30000, CONST_ME_RITUAL)
					return true
				end
			end

			local mirror = getTileItemById({x = 1036, y = 1321, z = 6}, 7959)
			if(mirror and mirror.uid > 0) then --continue
				local secondMirror = getTileItemById({x = 1036, y = 1320, z = 6}, 7959)
				if(secondMirror and secondMirror.uid > 0) then --abuse
					doRemoveItem(mirror.uid)
					doSendDistanceShoot({x = 1042, y = 1322, z = 6}, {x = 1036, y = 1321, z = 6}, CONST_ANI_SMALLHOLY)
					addEvent(doSendMagicEffect, 100, {x = 1036, y = 1321, z = 6}, CONST_ME_POFF)
				else
					doSendDistanceShoot({x = 1042, y = 1322, z = 6}, {x = 1036, y = 1321, z = 6}, CONST_ANI_SMALLHOLY)
					addEvent(doSkullUsed, 350, 2, 3)
				end
			else
				doSendDistanceShoot({x = 1042, y = 1322, z = 6}, {x = 1036, y = 1321, z = 6}, CONST_ANI_SMALLHOLY)
				addEvent(doSendMagicEffect, 100, {x = 1036, y = 1321, z = 6}, CONST_ME_POFF)
			end
		elseif(turn == 3) then
			local positions = {{x = 1037, y = 1321, z = 6}, {x = 1038, y = 1321, z = 6}, {x = 1039, y = 1321, z = 6}, {x = 1040, y = 1321, z = 6}, {x = 1041, y = 1321, z = 6}}
			for _, pos in ipairs(positions) do
				local creature = getTopCreature(pos)
				if(creature and creature.uid > 0) then
					doSendDistanceShoot({x = 1036, y = 1321, z = 6}, pos, CONST_ANI_SMALLHOLY)
					doTargetCombatHealth(0, creature.uid, COMBAT_PHYSICALDAMAGE, -10000, -30000, CONST_ME_RITUAL)
					return true
				end
			end

			doSendDistanceShoot({x = 1036, y = 1321, z = 6}, {x = 1042, y = 1321, z = 6}, CONST_ANI_SMALLHOLY)
			addEvent(doSkullUsed, 350, 2, 4)
		elseif(turn == 4) then
			local positions = {{x = 1041, y = 1321, z = 6}, {x = 1040, y = 1321, z = 6}, {x = 1039, y = 1321, z = 6}, {x = 1039, y = 1320, z = 6}, {x = 1038, y = 1320, z = 6}, {x = 1037, y = 1320, z = 6}}
			for _, pos in ipairs(positions) do
				local creature = getTopCreature(pos)
				if(creature and creature.uid > 0) then
					doSendDistanceShoot({x = 1042, y = 1321, z = 6}, pos, CONST_ANI_SMALLHOLY)
					doTargetCombatHealth(0, creature.uid, COMBAT_PHYSICALDAMAGE, -10000, -30000, CONST_ME_RITUAL)
					return true
				end
			end

			local mirror = getTileItemById({x = 1036, y = 1320, z = 6}, 7959)
			if(mirror and mirror.uid > 0) then --continue
				local secondMirror = getTileItemById({x = 1036, y = 1321, z = 6}, 7959)
				if(secondMirror and secondMirror.uid > 0) then --abuse
					doRemoveItem(mirror.uid)
					doSendDistanceShoot({x = 1042, y = 1321, z = 6}, {x = 1036, y = 1320, z = 6}, CONST_ANI_SMALLHOLY)
					addEvent(doSendMagicEffect, 100, {x = 1036, y = 1320, z = 6}, CONST_ME_POFF)
				else
					doSendDistanceShoot({x = 1042, y = 1321, z = 6}, {x = 1036, y = 1320, z = 6}, CONST_ANI_SMALLHOLY)
					addEvent(doSkullUsed, 350, 2, 5)
				end
			else
				doSendDistanceShoot({x = 1042, y = 1321, z = 6}, {x = 1036, y = 1320, z = 6}, CONST_ANI_SMALLHOLY)
				addEvent(doSendMagicEffect, 100, {x = 1036, y = 1320, z = 6}, CONST_ME_POFF)
			end
		elseif(turn == 5) then
			local positions = {{x = 1037, y = 1320, z = 6}, {x = 1038, y = 1320, z = 6}, {x = 1039, y = 1320, z = 6}, {x = 1040, y = 1320, z = 6}, {x = 1041, y = 1320, z = 6}}
			for _, pos in ipairs(positions) do
				local creature = getTopCreature(pos)
				if(creature and creature.uid > 0) then
					doSendDistanceShoot({x = 1036, y = 1320, z = 6}, pos, CONST_ANI_SMALLHOLY)
					doTargetCombatHealth(0, creature.uid, COMBAT_PHYSICALDAMAGE, -10000, -30000, CONST_ME_RITUAL)
					return true
				end
			end

			doSendDistanceShoot({x = 1036, y = 1320, z = 6}, {x = 1042, y = 1320, z = 6}, CONST_ANI_SMALLHOLY)
			addEvent(doSkullUsed, 350, 2, 6)
		elseif(turn == 6) then
			local positions = {{x = 1041, y = 1320, z = 6}, {x = 1040, y = 1320, z = 6}, {x = 1039, y = 1320, z = 6}}
			for _, pos in ipairs(positions) do
				local creature = getTopCreature(pos)
				if(creature and creature.uid > 0) then
					doSendDistanceShoot({x = 1042, y = 1320, z = 6}, pos, CONST_ANI_SMALLHOLY)
					doTargetCombatHealth(0, creature.uid, COMBAT_PHYSICALDAMAGE, -10000, -30000, CONST_ME_RITUAL)
					return true
				end
			end

			doSendDistanceShoot({x = 1042, y = 1320, z = 6}, {x = 1037, y = 1319, z = 6}, CONST_ANI_SMALLHOLY)
			local wall = getTileItemById({x = 1037, y = 1319, z = 6}, 1498)
			if(wall and wall.uid > 0) then
				doSendMagicEffect({x = 1037, y = 1319, z = 6}, CONST_ME_RITUAL)
				doRemoveItem(wall.uid)
				addEvent(doCreateItem, 1000 * 60, 1498, {x = 1037, y = 1319, z = 6})
			end

		end
	end

	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(exhaustion.check(cid, 17011)) then
		return doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 17011, 2)

	doSendDistanceShoot(fromPosition, toPosition, CONST_ANI_SMALLHOLY)

	local skull = getTileItemById(toPosition, 5017)
	if(skull and skull.uid > 0) then
		if(toPosition.x == 1052 and toPosition.y == 1336) then --{x = 1052, y = 1336, z = 5}
			doTransformItem(skull.uid, 5020)
			addEvent(doSendDistanceShoot, 100, {x = 1052, y = 1336, z = 5}, {x = 1054, y = 1335, z = 5}, CONST_ANI_SMALLHOLY)
			displayInvTileEffect(toPosition)
			addEvent(saveTransform, 1000 * 60 * 2, {x = 1052, y = 1336, z = 5}, 5020, 5017)
			addEvent(doSendMagicEffect, 100, toPosition, CONST_ME_YELLOW_RINGS)
			addEvent(doSkullUsed, 200, 1, 1)
			return true
		elseif(toPosition.x == 1031 and toPosition.y == 1322) then --{x = 1031, y = 1322, z = 6}
			doTransformItem(skull.uid, 5020)
			addEvent(saveTransform, 1000 * 3, {x = 1031, y = 1322, z = 6}, 5020, 5017)
			addEvent(doSkullUsed, 250, 2, 1)
		end
	end


	addEvent(doSendMagicEffect, 100, toPosition, CONST_ME_POFF)
	return true		
end
