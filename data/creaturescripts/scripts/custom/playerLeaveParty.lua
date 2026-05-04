function onLeaveParty(cid)
	if(getCreatureStorage(cid, PlayerStorageKeys.player_in_dungeon) > 0) then
		doCreatureSetStorage(cid, PlayerStorageKeys.player_run_dungeon, 0)
		 doCreatureSetStorage(cid, PlayerStorageKeys.player_in_dungeon, 0)
		doTeleportThing(cid, {x = 1000, y = 1000, z = 7}, false)
	end

	return true
end
