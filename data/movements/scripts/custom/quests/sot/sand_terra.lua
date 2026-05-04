local function removeTp()
	local tp = getTileItemById({x = 953, y = 1156, z = 11}, 1387)
	if(not tp or tp.uid <= 0) then
		return false
	end	
	doRemoveItem(tp.uid, 1)
	doSendMagicEffect({x = 953, y = 1156, z = 11}, CONST_ME_POFF)
	return true
end

local function doImbaEffects(round)
	if(round == 1) then
		doSendDistanceShoot({x = 947, y = 1154, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1154, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 1000, round + 1)
	elseif(round == 2) then
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 947, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 959, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 947, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 959, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 1000, round + 1)
	elseif(round == 3) then
		doSendDistanceShoot({x = 947, y = 1160, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1160, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 900, round + 1)
	elseif(round == 4) then
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 947, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 959, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 947, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 959, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 800, round + 1)
	elseif(round == 5) then
		doSendDistanceShoot({x = 947, y = 1160, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1160, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 700, round + 1)
	elseif(round == 6) then
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 947, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 959, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 947, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 959, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 600, round + 1)
	elseif(round == 7) then
		doSendDistanceShoot({x = 947, y = 1160, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1160, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 500, round + 1)
	elseif(round == 8) then
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 947, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 959, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 947, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 959, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 400, round + 1)
	elseif(round == 9) then
		doSendDistanceShoot({x = 947, y = 1160, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1160, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 300, round + 1)
	elseif(round == 10) then
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 947, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 959, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 947, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 959, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 250, round + 1)
	elseif(round == 11) then
		doSendDistanceShoot({x = 947, y = 1160, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1160, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 250, round + 1)
	elseif(round == 12) then
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 947, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 959, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 947, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 959, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 250, round + 1)
	elseif(round == 13) then
		doSendDistanceShoot({x = 947, y = 1160, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1160, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 250, round + 1)
	elseif(round == 14) then
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 947, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 959, y = 1160, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 947, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 959, y = 1160, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 250, round + 1)
	elseif(round == 15) then
		doSendDistanceShoot({x = 947, y = 1160, z = 11}, {x = 949, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 959, y = 1160, z = 11}, {x = 957, y = 1158, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		addEvent(doImbaEffects, 250, round + 1)
	else -- last one
		doSendDistanceShoot({x = 949, y = 1158, z = 11}, {x = 953, y = 1156, z = 11}, CONST_ANI_ENERGY)
		doSendDistanceShoot({x = 957, y = 1158, z = 11}, {x = 953, y = 1156, z = 11}, CONST_ANI_ENERGY)
		doSendMagicEffect({x = 949, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 957, y = 1158, z = 11}, CONST_ME_MAGIC_RED)
		doSendMagicEffect({x = 953, y = 1156, z = 11}, CONST_ME_TELEPORT)
		doCreateTeleport(1387, {x = 983, y = 1186, z = 12}, {x = 953, y = 1156, z = 11})
		addEvent(removeTp, 300 * 1000)
		doSetStorage(10059, 0)
	end
	return true
end

function onAddItem(moveitem, tileitem, position, cid)
	if(moveitem.itemid == 7491 and (moveitem.actionid == 19004 or moveitem.actionid == 19005)) then
		doSendMagicEffect(position, CONST_ME_MAGIC_GREEN)
		local positions = {{x = 947, y = 1154, z = 11}, {x = 959, y = 1154, z = 11}}
		local first_scroll = getTileItemById(positions[1], 7491)
		local scrolls = 0
		if(first_scroll and first_scroll.uid and first_scroll.uid > 0) then
			scrolls = 1
		end
		local second_scroll = getTileItemById(positions[2], 7491)
		if(second_scroll and second_scroll.uid and second_scroll.uid > 0) then
			scrolls = scrolls + 1
		end
		if(scrolls == 2) then
			if(getStorage(10059) <= 0) then
				doSetStorage(10059, 1)
				doRemoveItem(first_scroll.uid, 1)
				doRemoveItem(second_scroll.uid, 1)
				doSendMagicEffect(positions[1], CONST_ME_TELEPORT)
				doSendMagicEffect(positions[2], CONST_ME_TELEPORT)
				doImbaEffects(1)
			end
		end
	else
		doSendMagicEffect(position, CONST_ME_MAGIC_RED)
	end
	return true
end
