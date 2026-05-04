function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(thingPos(cid).x ~= toPosition.x or thingPos(cid).y ~= toPosition.y) then
		return true
	end

	if(not exhaustion.check(cid, 92055)) then
		doPlaceBomb(cid)
		local cooldown_now = getCreatureStorage(cid, 92053)
		exhaustion.set(cid, 92055, 5 - cooldown_now)
	else
		local seconds = (exhaustion.get(cid, 92055) > 0 and exhaustion.get(cid, 92055) or 1)
		doPlayerSendCancel(cid, "Wait "..seconds.." second"..(seconds > 1 and "s" or "").." more to place next bomb.")
		return true
	end
	return true
end	
