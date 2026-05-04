function onStatsChange(cid, attacker, type, combat, value)
	if type == STATSCHANGE_HEALTHLOSS then
	local switches = {{x = 544, y = 980, z = 15}, {x = 533, y = 983, z = 15}, {x = 546, y = 990, z = 15}, {x = 535, y = 995, z = 15}}
	local count = 0
	for _, pos in ipairs(switches) do
		local switch = getTileItemById(pos, 3710)
		if(switch and switch.uid > 0) then
			count = count + 1
		end
	end

	if(count ~= #switches) then
		  return false
        end
        end
    return true
end
