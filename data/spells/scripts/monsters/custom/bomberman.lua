local function doBombThatTile(pos, fullExplode)
	local ITEM_BLOCK = 10755
	if (getTileItemById(pos, ITEM_BLOCK).uid > 0) then
		return false
	end

	local ITEM_BARREL = 9468
	local item = getTileItemById(pos, ITEM_BARREL)
	if(item.uid > 0) then
		if(fullExplode) then
			doRemoveItem(item.uid)
			doSendMagicEffect(pos, CONST_ME_POFF)			
		else
			return false
		end
	end
	doSendMagicEffect(pos, CONST_ME_FIREAREA)
	local mob = getTopCreature(pos)
	if(isPlayer(mob.uid)) then 
		onBombCreature(mob.uid, false)
	end
	return true
end

local function doMonsterBomb(cidPos, dir)
	local pos = getPositionByDirection(cidPos, dir, 1)

	local resultFirst = doBombThatTile(pos, true)
	if(resultFirst == false) then
		return true
	end

	pos = getPositionByDirection(pos, dir, 1)
	local resultSecond = doBombThatTile(pos, false)
	if(resultSecond == false) then
		return true
	end

	pos = getPositionByDirection(pos, dir, 1)
	local resultThird = doBombThatTile(pos, false)
	if(resultThird == false) then
		return true
	end

	pos = getPositionByDirection(pos, dir, 1)
	doBombThatTile(pos, false)

	return true
end

function onCastSpell(cid, var)
	local dir = getCreatureLookDirection(cid)	
	doMonsterBomb(thingPos(cid), dir)
	return true	
end
