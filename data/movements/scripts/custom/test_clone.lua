local function doCloneMembers(members)
	for _, pid in ipairs(members) do
		local clone = doCreateCustomMonster(getCreatureName(pid), thingPos(pid), getCreatureOutfit(pid), getCreatureMaxHealth(pid), getCreatureMaxMana(pid), getCreatureSpeed(pid), getPlayerFullDescription(pid), getVocName(getPlayerVocation(pid)))

		registerCreatureEvent(clone, "last_bastion")
		doSendMagicEffect(thingPos(clone), CONST_ME_TELEPORT)
	end
	return true
end

local function displayCloneAnimation(members, turn, round)
	if(turn % 2 == 0) then
		local phrases = {"Face yourself!", "I'm coming", "Can you beat yourself?", "Phsssss...", "NOOooo!", "Asheeesss..."}
		local poss = {x = math.random(1023, 1031), y = math.random(1334, 1341), z = 7}
		doCreatureSay(members[math.random(1, #members)], phrases[math.random(1,#phrases)], TALKTYPE_MONSTER_SAY, false, 0, poss)
		doSendMagicEffect(poss, CONST_ME_YALAHARIGHOST)
	end

	if(round <= 10) then
		if(turn == 1) then
			doSendDistanceShoot({x = 1027, y = 1338, z = 7}, {x = 1027, y = 1335, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1027, y = 1338, z = 7}, {x = 1027, y = 1335, z = 7}, CONST_ANI_EXPLOSION)			
			addEvent(displayCloneAnimation, 400, members, turn + 1, round)
		elseif(turn == 2) then
			doSendDistanceShoot({x = 1027, y = 1335, z = 7}, {x = 1025, y = 1334, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1027, y = 1335, z = 7}, {x = 1025, y = 1334, z = 7}, CONST_ANI_EXPLOSION)
			doSendDistanceShoot({x = 1027, y = 1335, z = 7}, {x = 1029, y = 1334, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1027, y = 1335, z = 7}, {x = 1029, y = 1334, z = 7}, CONST_ANI_EXPLOSION)
			addEvent(displayCloneAnimation, 300, members, turn + 1, round)
		elseif(turn == 3) then
			doSendDistanceShoot({x = 1025, y = 1334, z = 7}, {x = 1024, y = 1340, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1025, y = 1334, z = 7}, {x = 1024, y = 1340, z = 7}, CONST_ANI_EXPLOSION)
			doSendDistanceShoot({x = 1029, y = 1334, z = 7}, {x = 1030, y = 1340, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1029, y = 1334, z = 7}, {x = 1030, y = 1340, z = 7}, CONST_ANI_EXPLOSION)
			addEvent(displayCloneAnimation, 400, members, turn + 1, round)
		elseif(turn == 4) then
			doSendDistanceShoot({x = 1024, y = 1340, z = 7}, {x = 1027, y = 1342, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1030, y = 1340, z = 7}, {x = 1027, y = 1342, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1024, y = 1340, z = 7}, {x = 1027, y = 1342, z = 7}, CONST_ANI_EXPLOSION)
			doSendDistanceShoot({x = 1030, y = 1340, z = 7}, {x = 1027, y = 1342, z = 7}, CONST_ANI_EXPLOSION)
			addEvent(displayCloneAnimation, 300, members, turn + 1, round)
		elseif(turn == 5) then
			doSendDistanceShoot({x = 1027, y = 1342, z = 7}, {x = 1027, y = 1338, z = 7}, CONST_ANI_ENERGYBALL)
			doSendDistanceShoot({x = 1027, y = 1342, z = 7}, {x = 1027, y = 1338, z = 7}, CONST_ANI_EXPLOSION)
			addEvent(displayCloneAnimation, 300, members, 1, round + 1)
		end
	else
		for _, pid in ipairs(members) do
			doSendDistanceShoot({x = 1027, y = 1342, z = 7}, thingPos(pid), CONST_ANI_ENERGYBALL)
		end
		addEvent(doCloneMembers, 3000, members)
	end
	
	return true
end
function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition)
if (not isPlayer(cid)) then
	return false
end
local aid = item.actionid
if(aid == 2014) then --bastion quest clone teleport.
		if(globalExhaustion.check("bastionClone")) then
			doSendMagicEffect(fromPosition, CONST_ME_POFF)
			return doPlayerSendCancel(cid, "On cooldown.")
		end	

		local specs = getSpectators({x = 1027, y = 1336, z = 7}, 7, 7, false)
		local deny = false
		if(specs and #specs > 0) then
			for _, pid in ipairs(specs) do
				if(isMonster(pid)) then
					deny = true
					break
				end
			end
		end

		if(deny) then
			if(fromPosition.x ~= 0) then -- player just logged in
				doTeleportThing(cid, fromPosition, true)
			end
			return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to kill all monsters around, in order to pass.")
		end	

		local partyLeader = getPlayerParty(cid)
		if(not partyLeader or partyLeader == nil) then
			doTeleportThing(cid, fromPosition, true)
			return doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Time to get a party.")
		end

		local members = getPartyMembers(cid)
		if(#members ~= 4) then
			doTeleportThing(cid, fromPosition, true)
			return doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need 4 players in party in order to pass.")
		end

		local faced = true
		for _, pid in ipairs(members) do
			if(getCreatureStorage(pid, "facedHimself") <= 0) then
				faced = false
				break
			end
		end
		
		if(faced) then
			local tmpPoss = {{x = 1020, y = 1322, z = 5}, {x = 1029, y = 1322, z = 5}}
			for _, pid in ipairs(members) do
				doTeleportThing(pid, tmpPoss[math.random(1,2)])
				doCreatureSetStorage(pid, "facedHimself", 0)
			end
		else --summon clones
			globalExhaustion.set("bastionClone", 60 * 2)
			local previous = nil
			for _, pid in ipairs(members) do
				if(previous ~= nil) then
					doSendDistanceShoot(thingPos(previous), thingPos(pid), CONST_ANI_ENERGYBALL)
				end
				previous = pid
			end
			addEvent(doSendDistanceShoot, 500, thingPos(partyLeader), {x = 1027, y = 1341, z = 7}, CONST_ANI_ENERGYBALL)
			addEvent(doSendDistanceShoot, 1000, {x = 1027, y = 1341, z = 7}, {x = 1027, y = 1338, z = 7}, CONST_ANI_ENERGYBALL)
			addEvent(displayCloneAnimation, 1500, members, 1, 1)
		end
	end
return true
end