local function doEffects(cid)
	if(not isPlayer(cid)) then
		return true
	end
	local tmp = thingPos(cid)
	doSendDistanceShoot({x=tmp.x-1, y=tmp.y-1, z=tmp.z}, {x=tmp.x-1, y=tmp.y+1, z=tmp.z}, CONST_ANI_ENERGY)
	doSendDistanceShoot({x=tmp.x-1, y=tmp.y+1, z=tmp.z}, {x=tmp.x+1, y=tmp.y+1, z=tmp.z}, CONST_ANI_ENERGY)
	doSendDistanceShoot({x=tmp.x+1, y=tmp.y+1, z=tmp.z}, {x=tmp.x+1, y=tmp.y-1, z=tmp.z}, CONST_ANI_ENERGY)
	doSendDistanceShoot({x=tmp.x+1, y=tmp.y-1, z=tmp.z}, {x=tmp.x-1, y=tmp.y-1, z=tmp.z}, CONST_ANI_ENERGY)
	return true
end

local function doTpBackToCity(cid, count, price, position)
	if(not isPlayer(cid)) then
		return true
	end
	
	if(not isFreeFromBattle(cid)) then
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
		doCreatureSetStorage(cid, 15231, 0)
		return true
	end

	local tmp = thingPos(cid)
	if(tmp.x ~= position.x or tmp.y ~= position.y or tmp.z ~= position.z) then 
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
		doCreatureSetStorage(cid, 15231, 0)
		return true
	end
	
	if(count == 0) then --teleport
		doPay(cid, price)
		doSendMagicEffect(thingPos(cid), CONST_ME_TELEPORT)
		doCreatureSetStorage(cid, 15231, 0)
		doTeleportToTemple(cid)
		doSendMagicEffect(thingPos(cid), CONST_ME_TELEPORT)
		exhaustion.set(cid, 15239, 30 * 60)		
	else
		local color = COLOR_RED
		if(count >= 4) then
			color = COLOR_RED
		elseif(count > 2) then
			color = COLOR_YELLOW
		else
			color = COLOR_GREEN
		end
		
		doSendAnimatedText(tmp, count, color)
		doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_GREEN)			
		addEvent(doTpBackToCity, 1000, cid, count - 1, price, position)
		doEffects(cid)
		addEvent(doEffects, 500, cid)
	end	
	return true
end

function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return false
	end
	
	local checkpoint = getThisCheckpoint(cid)
	if(not checkpoint) then
		return false
	end
	--we got checkpoint, check if maybe u used teleport
	local fromTemple = false
	if(fromPosition and (fromPosition.x == 1049 and fromPosition.y == 1052 and fromPosition.z == 4)) then
		fromTemple = true
	end
	if(not fromPosition or fromPosition.x == 0) then
		fromTemple = true
	end
	if(position.x == fromPosition.x and position.y == fromPosition.y) then --todo test this
		doSendMagicEffect(position, CONST_ME_TELEPORT)
		return true
	end
	if(fromTemple) then --show effects
		doSendAuraAnimation(cid, CONST_ANI_ENERGYBALL)
		addEvent(valid(doSendAuraAnimation), 250, cid, CONST_ANI_ENERGYBALL)
		doSendMagicEffect(position, CONST_ME_TELEPORT)
		return true
	end
		
	--no, u step on it, lets check for activation
	local storage = tonumber(checkpoint[5])
	if(not storage and storage ~= 0) then
		return true
	end
	local premium = checkpoint[6]
	if(premium and not isPremium(cid)) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "This checkpoint can be used only by premium account players.")
		return false
	end
	local level = tonumber(checkpoint[4])
	if(level and level > 0 and (level > getPlayerLevel(cid))) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You need at least level "..level.." to activate this checkpoint.")
		return false
	end
	if(not fromTemple and storage > 0 and getCreatureStorage(cid, storage) <= 0) then
		doCreatureSetStorage(cid, storage, 1)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully activated checkpoint("..(checkpoint[1]).."), now it will be displayed in your teleports list in temple.")
		doGratz(cid)
	elseif(not fromTemple) then
		if(exhaustion.get(cid, 15239)) then
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can not use checkpoints so often, you will be able to use it again in "..timeString(exhaustion.get(cid, 15239))..".")
			doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
			return true
		end

		local price = checkpoint[7]
		local canPay = false
		if(not price or (price == 0 or price == nil) or (getPlayerBalance(cid) >= price) or (getPlayerMoney(cid) >= price)) then
			canPay = true
		end

		if(not canPay) then
			doPlayerSendCancel(cid, "Sorry, you need "..price.." gold to use teleporter.")
			local back = fromPosition
			if(fromPosition.x == 0) then -- player just logged in
				back = getTownTemplePosition(getPlayerTown(cid))
				doSendMagicEffect(back, CONST_ME_TELEPORT)
			end

			doTeleportThing(cid, back, true)
			return true
		end		

		if(not isFreeFromBattle(cid)) then
			local lowest = whenBattleEnds(cid)	
			doPlayerSendCancel(cid, "Sorry, you need to stay "..lowest.." second"..(lowest == 1 and "" or "s").." away from battle, in order to use checkpoint.")
			local back = fromPosition
			if(fromPosition.x == 0) then -- player just logged in
				back = getTownTemplePosition(getPlayerTown(cid))
				doSendMagicEffect(back, CONST_ME_TELEPORT)
			end

			doTeleportThing(cid, back, true)
			return true
		end
		
		if(getCreatureStorage(cid, 15231) == 0) then
			doCreatureSetStorage(cid, 15231, 1)
			local pointPos = checkpoint[2]
			doTpBackToCity(cid, 5, price, pointPos)
			if(price == 0) then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You will be teleported to the temple in 5 seconds.")
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You will be charged for "..price.." gold for teleporting to the temple.")
			end
			return true
		end
		doPlayerSendCancel(cid, "This checkpoint is already activated.")
	end

	return true
end