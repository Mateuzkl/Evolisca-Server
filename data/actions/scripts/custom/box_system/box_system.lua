dofile('data/lib/custom_box_system.lua')
function onUse(cid, item, fromPosition, itemEx, toPosition)
	return BoxSystem:onUse(cid, item, fromPosition, itemEx, toPosition)
end
