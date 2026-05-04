function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isPlayer(cid)) then
	if getPlayerStorageValue(cid, PlayerStorageKeys.immue_npc_missions_check) == 3 then
	doTeleportThing(cid, {x = 1844, y = 741, z = 7})
	doCreatureSetStorage(cid, PlayerStorageKeys.immue_npc_missions_check, 4)
		doPlayerSaveEx(cid)
		end
	end
	return true
end
