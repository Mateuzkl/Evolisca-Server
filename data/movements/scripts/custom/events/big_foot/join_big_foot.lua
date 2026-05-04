local positions = {{x=983, y=1951, z=7}, {x=1002, y=1951, z=7}, {x=1026, y=1948, z=7}, {x=1054, y=1948, 7}, {x=1071, y=1953, z=7}, {x=1006, y=1940, z=7}, {x=1018, y=1936, z=7}, {x=1052, y=1936, z=7}, {x=1068, y=1941, z=7}, {x=1074, y=1931, z=7}, {x=1059, y=1925, z=7}, {x=1030, y=1926, z=7}, {x=996, y=1930, z=7}, {x=1045, y=1919, z=7}, {x=1060, y=1925, z=7}, {x=1013, y=1915, z=7}, {x=985, y=1916, z=7}, {x=979, y=1935, z=7}, {x=992, y=1913, z=7}, {x=1028, y=1908, z=7}, {x=1014, y=1904, z=7}, {x=980, y=1900, z=7}, {x=999, y=1894, z=7}, {x=980, y=1881, z=7}, {x=985, y=1873, z=7}, {x=1007, y=1924, z=7}, {x=1013, y=1874, z=7}, {x=1015, y=1883, z=7}, {x=1023, y=1875, z=7}, {x=1039, y=1876, z=7}, {x=1038, y=1887, z=7}, {x=1054, y=1878, z=7}, {x=1072, y=1873, z=7}, {x=1075, y=1890, z=7}, {x=1064, y=1886, z=7}, {x=1047, y=1896, z=7}, {x=1050, y=1910, z=7}, {x=1072, y=1909, z=7}}


function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	if(getStorage(GlobalStorageKeys.event_will_start_or_no) == 1) then
		doCreatureSetStorage(cid, PlayerStorageKeys.players_in_event, 1) --player in event
		doPlayerSendTextMessage(cid, 21, "Welcome to the event. You need to survive against Big Foots (Don't even try to fight, just run!). The last man standing - wins.")
		if(fromPosition ~= nil) then
			doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
		end
		return doTeleportThing(cid, positions[math.random(1,#positions)], false)
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Sorry, event was canceled.")
		doRemoveItem(item.uid, 1)
		return doTeleportThing(cid, getTownTemplePosition(getPlayerTown(cid)), false)
	end

	
	return true
end
