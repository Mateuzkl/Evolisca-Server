local function SendEffects(cid, pid)
	if((not isPlayer(cid))) then
		return false
	end
	
	local cid_pos = getThingPosition(cid)
	--local effects = {28,29,30,35,40,14,10,3,4}
	local pid_pos = {x = 17031, y = 16647, z = 8}
	local positions = {x = 17032, y = 16653, z = 8}
	local effects = {140,141,143,144}
		doSendDistanceShoot(positions, pid_pos, effects[math.random(1,4)])
end
function onAddItem(moveitem, tileitem, position, cid)
	if(isPlayerPzLocked(cid)) then
		doPlayerSendCancel(cid, "Wait for your pz lock before going here.")
		return true
	end

	if(moveitem.itemid == 9010) then		
		local first = getTileItemById({x = 17031, y = 16647, z = 8}, 1544)
		if(first and first.uid > 0) then
			doRemoveItem(first.uid)
			SendEffects(cid, pid)
			for x = 1, 40 do
		local n = 40 - x
			addEvent(doSendAnimatedText, x * 1000, {x = 17031, y = 16647, z = 8}, n > 0 and tostring(n), 180)
		end
			addEvent(doCreateItem,1000 * 40, 1544, 1, {x = 17031, y = 16647, z = 8})
			doSendMagicEffect({x = 17031, y = 16647, z = 8}, CONST_ME_POFF)
			doRemoveItem(moveitem.uid, 1)	
		end
	else
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "You placing item on the tile, but nothing happens.")
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
	return true
end
