local function removeTeleport()
	local item = getTileItemById({x = 905, y = 1221, z = 8}, 1387)
	if(item and item.uid > 0) then
		doRemoveItem(item.uid)
	end
	return true
end

function onDeath(cid, corpse, deathList)
	addEvent(removeTeleport, 1000 * 120)
	doCreateTeleport(1387, {x = 912, y = 1221, z = 8}, {x = 905, y = 1221, z = 8})
	return true
end
