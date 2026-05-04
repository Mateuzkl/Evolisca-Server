function onUse(cid, item, fromPosition, itemEx, toPosition)
	if (isPlayer(cid)) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.captain_jact_quest) == 3 then
		doCreatureSetStorage(cid, PlayerStorageKeys.captain_jact_quest, 4)
		doGratz(cid)	
	end
	end
	return true
end