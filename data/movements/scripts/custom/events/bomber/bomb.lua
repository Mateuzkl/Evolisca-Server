function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if(isPlayerGhost(cid)) then
		return true
	end
	if getCreatureStorage(cid, 15034) == 1 then
		doCreatureSetStorage(cid, 15034, 2)
		return true
	end
	if(fromPosition.x ~= 0 and toPosition.x ~= 0) then
		local bomb_from = getTileItemById(fromPosition, 10571).uid
		local bomb_to = getTileItemById(toPosition, 10571).uid
		if bomb_from > 0 and bomb_to > 0 then
			doCreatureSetStorage(cid, 15034, 1)
		end
		doTeleportThing(cid, fromPosition, true)
		doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
	end
	
	return true
end
