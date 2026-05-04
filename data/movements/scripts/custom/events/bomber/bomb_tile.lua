function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if(isPlayerGhost(cid)) then
		return true
	end
	if getCreatureStorage(cid, 50045) == 1 then
		doCreatureSetStorage(cid, 50045, 2)
		return true
	end
	if((fromPosition.z == 8 and toPosition.z == 8) or (fromPosition.z == 7 and toPosition.z == 7 and fromPosition.y < 660)) then
		if(fromPosition.x ~= 0 and toPosition.x ~= 0) then
			if (fromPosition.x ~= toPosition.x and fromPosition.y ~= toPosition.y) then
				local bomb_from = getTileItemById(fromPosition, 10571).uid
				if bomb_from > 0 then
					doCreatureSetStorage(cid, 15034, 1)
				end
				doCreatureSetStorage(cid, 50045, 1)
				doTeleportThing(cid, fromPosition, true)
			end
		end
	end
	return true
end
