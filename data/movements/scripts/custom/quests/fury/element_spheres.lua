function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return false
	end
	local specs = getSpectators(fromPosition, 6, 6, false)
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

	local config = {
		{{x = 895, y = 389, z = 15}, PlayerStorageKeys.fury_quest_desert, "You have passed the desert sphere."},
		{{x = 855, y = 426, z = 15}, PlayerStorageKeys.fury_quest_fire, "You have passed the fire sphere."},
		{{x = 910, y = 415, z = 15}, PlayerStorageKeys.fury_quest_ice, "You have passed the ice sphere."},
		{{x = 977, y = 576, z = 15}, PlayerStorageKeys.fury_quest_nature, "You have passed the nature sphere."}
	}

	local storage = 0
	local message = ""
	local found = false
	for _, array in ipairs(config) do
		if(array[1].x == position.x and array[1].y == position.y) then
			storage = array[2]
			message = array[3]
			found = true
		end
	end

	if(not found) then
		return print('elementh sphreses false')
	end
	if(getCreatureStorage(cid, storage) == -1) then
		doCreatureSetStorage(cid, storage, 1)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, message)
		doTeleportThing(cid, {x = 840, y = 381, z = 6})
		doSendMagicEffect({x = 840, y = 381, z = 6}, CONST_ME_TELEPORT)
	end

	doTeleportThing(cid, {x = 840, y = 381, z = 6})
	doSendMagicEffect({x = 840, y = 381, z = 6}, CONST_ME_TELEPORT)
	return true
end
