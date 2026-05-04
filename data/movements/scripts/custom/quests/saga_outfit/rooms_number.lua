function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	
if item.actionid == 10027 and getPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check) >= 1 then
doTeleportThing(cid, {x = 405, y = 1099, z = 3})


elseif item.actionid == 10028 and getPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check) >= 2 then
doTeleportThing(cid, {x = 289, y = 1217, z = 8})


elseif item.actionid == 10029 and getPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check) >= 3 then
doTeleportThing(cid, {x = 358, y = 1359, z = 8})
else
	doTeleportThing(cid, fromPosition, false)
end
	return true
end
