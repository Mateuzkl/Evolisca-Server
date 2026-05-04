dofile('data/lib/custom_box_system.lua')
function onDeath(cid, corpse, deathList)
	return BoxSystem:onDeath(cid, corpse, deathList) 
end
