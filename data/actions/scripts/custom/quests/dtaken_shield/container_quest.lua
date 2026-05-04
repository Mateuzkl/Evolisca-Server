function onUse(cid, item, fromPosition, itemEx, toPosition)
	local itemek = itemEx
	if(not itemek) then
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
		return false
	end

local function getWallBack()	
	local items_creat = doCreateItem(1355, 1, {x = 1927, y = 1350, z = 12})
	doItemSetAttribute(items_creat, "aid", 15287)
	return true
end
local function SendEffects(cid, pid)
	if((not isPlayer(cid))) then
		return false
	end
	
	local cid_pos = getThingPosition(cid)
	--local effects = {28,29,30,35,40,14,10,3,4}
	local pid_pos = {x = 1927, y = 1350, z = 12}
	local positions = {{x = cid_pos.x + 1, y = cid_pos.y + 1, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x-1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y-1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y - 1, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y - 1, z = cid_pos.z}}
	local effects = {32,33,34,39}
	for i = 1, #positions do
		doSendDistanceShoot(positions[i], pid_pos, effects[math.random(1,4)])
	end
end

	local done_quest = getCreatureStorage(cid, PlayerStorageKeys.draken_shield_pass_stone)
--if(done_quest >= 1) then 	
--	return doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have cooled down the stone.")
--	end

if(item.itemid == 40350 and itemek.actionid == 15287) then
		doRemoveItem(item.uid, 1)
		local first = getTileItemById({x = 1927, y = 1350, z = 12}, 1355)
		if(first and first.uid > 0) then
		addEvent(getWallBack, 1000*40)
		SendEffects(cid, pid)
		for x = 1, 40 do
		local n = 40 - x
			addEvent(doSendAnimatedText, x * 1000, {x = 1927, y = 1350, z = 12}, n > 0 and tostring(n), 180)
		end
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "The stone has been removed!The stone will reappear in 40 seconds..")
		doRemoveItem(first.uid)
		end
	end
if(item.itemid == 40837 and itemek.actionid == 15284) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have successfully filled the stone with poison.")
		doTransformItem(item.uid, 40831, 1)
		doGratz(cid)
	elseif(item.itemid == 40831 and itemek.actionid == 15285) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have successfully warmed up the stone.")
		doTransformItem(item.uid, 40835, 1)
		doGratz(cid)
	elseif(item.itemid == 40835 and itemek.actionid == 15286) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have successfully cooled down the stone..")
		doTransformItem(item.uid, 40839, 1)
		doGratz(cid)
	elseif(item.itemid == 40839) then
		if(done_quest == -1) then --do	
			doCreatureSetStorage(cid, PlayerStorageKeys.draken_shield_pass_stone, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You are using the stone. It tastes disgusting, but you feel yourself growing stronger.!")
			doSendMagicEffect(thingPos(cid), CONST_ME_SOUND_RED)				
			doGratz(cid)
			addAttributePoint(cid)
			doRemoveItem(item.uid, 1)
		else
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You try to use the stone, but it tastes incredibly unpleasant.")	
			doSendMagicEffect(fromPosition, CONST_ME_POFF)
		end
	else
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
		return false
	end

	return true
end
