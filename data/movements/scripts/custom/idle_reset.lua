function onAddItem(moveitem, tileitem, position, cid)
	if(cid and isPlayer(cid)) then
		doPlayerSetIdleTime(cid, 0)
	end
	return true
end
