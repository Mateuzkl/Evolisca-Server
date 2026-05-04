local seconds = 0
local minutes = 0

function onThink()
	seconds = seconds + 1
	if(seconds == 61) then
		seconds = 1
		minutes = minutes + 1
		if(minutes == 31) then --spawn doll, remove old one is not found
			minutes = 1

			--dolls
			local previous = table.unserialize(getStorage("prevDoll"))
			if(type(previous) == 'table' and table.size(previous) == 4) then --remove old doll
				local itemid = previous[1]
				local pos = {x = previous[2], y = previous[3], z = previous[4]}
				local doll = getTileItemById(pos, itemid)
				if(doll and doll.uid > 0) then
					doRemoveItem(doll.uid)
				end
			end

			doPlaceRandomDoll()
		end
	end
	
	--timeTravel(getNpcId())
	return true
end
