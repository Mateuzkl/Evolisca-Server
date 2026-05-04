local condition = createConditionObject(CONDITION_HASTE)
setConditionParam(condition, CONDITION_PARAM_TICKS, 5000)
setConditionParam(condition, CONDITION_PARAM_SPEED, -500)
setConditionParam(condition, CONDITION_PARAM_SUBID, 2)

local function doLaunchAttack(cid, jump, actor)
	if(actor and actor ~= nil and isPlayer(cid) and isPlayer(actor)) then
		doSendDistanceShoot(thingPos(actor), thingPos(cid), CONST_ANI_ICECLAW)		
		local damage = jump * 200
		doTargetCombatHealth(nil, cid, COMBAT_PHYSICALDAMAGE, -damage, -damage, CONST_ME_LONGCLOT)
		doAddCondition(cid, condition)
	elseif(isPlayer(cid)) then
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end

	if(not isPlayer(cid)) then
		return true
	end

	--doCreatureSay(cid, jump, TALKTYPE_MONSTER_SAY)

	if(jump >= 35) then
		return true	
	end

	local spectators = getSpectators(thingPos(cid), 3, 3, false)
	local nextTargets = {}
	if(spectators) then
		for _, pid in ipairs(spectators) do
			if(isPlayer(pid) and cid ~= pid) then
				table.insert(nextTargets, pid)			
			end
		end
	end

	if(#nextTargets > 0) then
		local nextTar = nextTargets[math.random(1,#nextTargets)]
		doSendMagicEffect(thingPos(nextTar), CONST_ME_MAGIC_RED)
		addEvent(doLaunchAttack, 500, nextTar, jump + 1, cid)
	else
		addEvent(doLaunchAttack, 500, cid, jump + 1, nil)
	end

	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local main = false
	local tmp = thingPos(item.uid)
	if(tmp.x == 1043 and tmp.y == 1325) then
		main = true
	end

	local stored = getStorage("castleQuestTmp")
	if(stored == "-1") then
		stored = {}
	else
		stored = table.unserialize(stored)
		if(type(stored) ~= 'table') then
			stored = {}
		end
	end

	local members = getPartyMembers(getPlayerParty(cid))
	if(not members or #members < 4) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can't pass alone!")
		return false
	end

	if(not main) then --show tip and set storage
		stored = {}
		local str = ""
		local tries = 0
		while(#stored < 4) do
			local picked = members[math.random(1, #members)]
			if(not isInArray(stored, picked)) then
				table.insert(stored, picked)
				if(str == "") then
					str = getCreatureName(picked)
				else
					str = str..", "..getCreatureName(picked)
				end
			end

			tries = tries + 1

			if(tries >= 50) then
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Error happened, report to the administrator! Errcode: 28hx7d66.")
				break
			end
		end

		if(#stored >= 4) then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Shh... "..str)
			doSetStorage("castleQuestTmp", table.serialize(stored))
		end

		return true
	else
		if(#stored ~= 4) then
			return doLaunchAttack(cid, 1, nil)
		end

		local positions = {{x = 1044, y = 1323, z = 5}, {x = 1045, y = 1323, z = 5}, {x = 1044, y = 1324, z = 5}, {x = 1045, y = 1324, z = 5}}
		local success = true
		for i = 1, 4 do
			if(not isPlayer(stored[i])) then
				success = false
				break
			end

			local tmp = thingPos(stored[i])
			if(tmp.x ~= positions[i].x or tmp.y ~= positions[i].y) then
				success = false
				break
			end
		end

		if(not success) then
			return doLaunchAttack(cid, 1, nil)
		end

		local wall = getTileItemById({x = 1044, y = 1321, z = 5}, 1498)
		if(wall and wall.uid > 0) then
			doSendMagicEffect(thingPos(wall.uid), CONST_ME_WHITEMAGIC)
			doRemoveItem(wall.uid)
			addEvent(doCreateItem, 25000, 1498, {x = 1044, y = 1321, z = 5})
		end
	end

	return true
end