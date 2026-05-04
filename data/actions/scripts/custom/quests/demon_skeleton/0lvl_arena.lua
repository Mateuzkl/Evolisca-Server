local function doFinishArena(cid)
	if(isPlayer(cid)) then
		local pos = thingPos(cid)
		if (pos.x >= 1029 and pos.x <= 1035) and (pos.y >= 948 and pos.y <= 954) then
			doTeleportThing(cid, {x = 811, y = 798, z = 5})
			doCreatureSetStorage(cid, PlayerStorageKeys.demon_skeleton_area_check, 1)
			addAttributePoint(cid)
			doPlayerAddItem(cid, 2501, 1, true)
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "Congratulations! You're alive.You received ceremonial mask, 3000 experience points and 75 platinum coins!")
			doPlayerAddExp(cid, 3000)
			doPlayerAddItem(cid, 2152, 75, true)				
			doSendAnimatedText(getCreaturePosition(cid), 3000, TEXTCOLOR_WHITE)
			doGratz(cid)
		end
	end
	
	setGlobalStorageValue(10002, 0)
	return true
end

local function doArenaKillingStrike(side, tile)
	local top = {{x = 1030, y = 950, z = 9}, {x = 1031, y = 950, z = 9}, {x = 1032, y = 950, z = 9}, {x = 1033, y = 950, z = 9}, {x = 1034, y = 950, z = 9}}
	local mid = {{x = 1030, y = 951, z = 9}, {x = 1031, y = 951, z = 9}, {x = 1032, y = 951, z = 9}, {x = 1033, y = 951, z = 9}, {x = 1034, y = 951, z = 9}}
	local bot = {{x = 1030, y = 952, z = 9}, {x = 1031, y = 952, z = 9}, {x = 1032, y = 952, z = 9}, {x = 1033, y = 952, z = 9}, {x = 1034, y = 952, z = 9}}
	local using = {}
	if(side == 1) then
		using = top
	elseif(side == 2) then
		using = mid
	else
		using = bot
	end
	local pos = using[tile]
	if(pos) then
		doSendMagicEffect(pos, CONST_ME_INFERNO)

		local hitted = getTopCreature(pos)
		if(hitted and isCreature(hitted.uid)) then
			local value = getCreatureMaxHealth(hitted.uid)

				value = value + (getCreatureMana(hitted.uid) * 0.2)
			local our_damage = math.random(1, (value + 1))
			if(our_damage > 2500) then
				our_damage = 2500
			end
			our_damage = -our_damage
			
			doTargetCombatHealth(nil, hitted.uid, COMBAT_FIREDAMAGE, our_damage, our_damage, CONST_ME_HITBYFIRE)
		end
	end
	if(tile < 5) then
		addEvent(doArenaKillingStrike, 500, side, tile + 1)
	end
	return true
end

local function doArenaStrike(cid) 
	if (isPlayer(cid)) then
		local pos = getThingPosition(cid)
		if (pos.x >= 1029 and pos.x <= 1035) and (pos.y >= 948 and pos.y <= 954) then
			local value = getCreatureHealth(cid)
				value = value + (getCreatureMana(cid) * 0.4)

			if(not value or value <= 2) then
				value = 100
			end
			value = (value / 2.5) + 2
			local our_damage = -math.random(1, (value - 1))
			doTargetCombatHealth(nil, cid, COMBAT_FIREDAMAGE, our_damage, our_damage, CONST_ME_HITBYFIRE)
			local shooting_positions = {{x = 1030, y = 949, z = 9}, {x = 1030, y = 953, z = 9}, {x = 1034, y = 949, z = 9}, {x = 1034, y = 953, z = 9}}

			local position = thingPos(cid)
			doSendDistanceShoot(shooting_positions[math.random(1,#shooting_positions)], position, CONST_ANI_FIRE)
			doSendMagicEffect(position, CONST_ME_FIREATTACK)
			doSendAnimatedText(position, our_damage, COLOR_DARKRED)
		end
	end
	return true
end

local function doLowLevelArena(cid, count)
	if(not isPlayer(cid)) then
		setGlobalStorageValue(10002, 0)
		return true
	end

	if(count <= 4) then
		doSendAnimatedText({x = 1032, y = 951, z = 9}, (5-count), COLOR_RED)
		addEvent(doLowLevelArena, 1000, cid, count + 1)
	elseif(count >= 5 and count <= 60) then
		doArenaStrike(cid)
		if(math.random(1,3) == 1) then
			doArenaKillingStrike(math.random(1,3), 1)
		end
		addEvent(doLowLevelArena, 1000, cid, count + 1)
		doSendAnimatedText({x = 1032, y = 949, z = 9}, (61-count), COLOR_GREEN)
	elseif(count == 61) then
		doFinishArena(cid)
	end
	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(getPlayerLevel(cid) < 100) then
		return doPlayerSendTextMessage(cid, 22, "Sorry, you need level 100 to enter.")
	end
	
	if(getCreatureStorage(cid, PlayerStorageKeys.demon_skeleton_area_check) ~= -1) then
		return doPlayerSendTextMessage(cid, 22, "Sorry, you already did that quest!")
	end
	
	local someone_inside = false
	local position = {x = 1032, y = 951, z = 9}
	local specs = getSpectators(position, 3, 3)
	
	if(getGlobalStorageValue(10002) ~= 1 and (specs == nil or specs == false)) then		
		doTeleportThing(cid, position, true)
		setGlobalStorageValue(10002, 1)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "Welcome to Fire Arena! You will be attacked in 5 seconds, prepare to heal yourself. Try to survive for 60 seconds.")		
		doLowLevelArena(cid, 1)		
	elseif((specs ~= nil and specs ~= false) and getGlobalStorageValue(10002) == 0) then
		doPlayerSendTextMessage(cid, 22, "You need to wait until arena will be free.")
	else
		doPlayerSendTextMessage(cid, 22, "You should wait until arena will be free.")
	end
	
	return true
end
