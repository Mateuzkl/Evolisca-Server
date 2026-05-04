function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if(not isPlayer(cid)) then
		return false
	end
	if(getCreatureStorage(cid, 881026) <= 0) then
  doCreatureSetStorage(cid, 881026, 1)
end
	return true
end


function onStepOut(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if(not isPlayer(cid)) then
		return false
	end
if(getCreatureStorage(cid, 881026) >= 1) then
	doCreatureSetStorage(cid, 881026, -1)
    end
	return true
end


