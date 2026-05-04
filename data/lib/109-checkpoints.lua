CHECKPOINTS = {
--{name, pos, id(channel), level, storage, premium,price}
--last id = 64
--last storage = 49022
--aid for zone 15251
{"10 - Temple", {x = 1000, y = 1000, z = 7}, 53, 8, 0, false, 0},
{"11 - Tasker", {x = 846, y = 971, z = 7}, 51, 8, 0, false, 0},
{"12 - Quests Room", {x = 811, y = 798, z = 5}, 52, 8, 0, false, 0},
{"13 - Infectanus Boss", {x = 1184, y = 957, z = 13}, 54, 200, 378630, true, 0},
{"14- Ward Barbarian Boss", {x = 776, y = 271, z = 8}, 55, 200, 378631, true, 0},
{"15 - Ethershreck Boss", {x = 735, y = 554, z = 11}, 56, 600, 378632, true, 0},
{"16 - Dracola Boss", {x = 1062, y = 466, z = 7}, 57, 600, 378633, true, 0},
{"17 - Actors Power Boss", {x = 2329, y = 818, z = 7}, 58, 600, 378634, true, 0},
{"18 - Ancient Fungus Boss", {x = 1381, y = 776, z = 12}, 59, 600, 378635, true, 0},
{"19 - Rahemos Boss", {x = 2106, y = 441, z = 7}, 60, 1200, 378636, true, 0},
{"20 - Azure Boss", {x = 2194, y = 563, z = 7}, 61, 1200, 378637, true, 0},
{"21 - Dark Sorcerer Boss", {x = 2322, y = 281, z = 7}, 62, 1200, 378638, true, 0},
{"22 - Glooth Bomb Boss", {x = 180, y = 515, z = 12}, 63, 820, 378639, true, 0},
{"23 - Mirage Key Island", {x = 2504, y = 1117, z = 5}, 64, 350, 378640, true, 0},
{"24 - Pirate Island", {x = 224, y = 1232, z = 7}, 65, 1200, 378641, true, 0},
{"25 - Roshmuul Island", {x = 2445, y = 528, z = 6}, 66, 1200, 378642, true, 0},
{"26 - Cerberus Boss", {x = 2650, y = 1115, z = 7}, 67, 800, 378643, true, 0},
{"27 - Shenlong Lord Boss", {x = 2493, y = 544, z = 15}, 68, 2500, 378644, true, 0},
{"28 - Mutated Visco Boss", {x = 2453, y = 116, z = 7}, 69, 2000, 378645, true, 0},
{"29 - Sorcelight Boss", {x = 2309, y = 1402, z = 15}, 70, 3000, 378646, true, 0},
{"30 - Arcanum Boss", {x = 2202, y = 1172, z = 15}, 71, 3000, 378647, true, 0},
{"31 - Gorillion Boss", {x = 2483, y = 1078, z = 15}, 72, 3000, 378648, true, 0},
{"32 - Grimreaper Boss", {x = 2199, y = 1585, z = 15}, 73, 4000, 378649, true, 0},
{"33 - Crystal Spider", {x = 1791, y = 3168, z = 6}, 74, 4000, 378650, true, 0},
{"34 - Nyx Boss", {x = 5833, y = 3084, z = 8}, 75, 2500, 378651, true, 0},
{"35 - Chillax Boss", {x = 1887, y = 3232, z = 6}, 76, 4000, 378652, true, 0},
{"36 - Barbarian", {x = 1734, y = 3330, z = 3}, 77, 4000, 378653, true, 0},
{"37 - Snowdrake Boss", {x = 2080, y = 3140, z = 7}, 78, 4000, 378654, true, 0}

}


function getThisCheckpoint(cid)
	if(not cid or not isPlayer(cid)) then
		return false
	end
	local pos = thingPos(cid)
	local ret = nil
	for _, checkpoint in ipairs(CHECKPOINTS) do
		local pointPos = checkpoint[2]
		--print('iterating')
		if(pointPos.x == pos.x and pointPos.y == pos.y and pointPos.z == pos.z) then
			ret = checkpoint
			--print('found')
			break
		end
	end
	return ret
end

function doLoadCheckpoints()
	for _, checkpoint in ipairs(CHECKPOINTS) do
		doWaypointAddTemporial(checkpoint[1], checkpoint[2], checkpoint[3], checkpoint[4], checkpoint[5], checkpoint[6])
	end
	return true
end

function doSendCheckpointsEffects()
	for _, checkpoint in ipairs(CHECKPOINTS) do
		if(checkpoint[5] ~= 0) then
			doSendAnimatedText(checkpoint[2], "C-Point!", COLOR_GREEN)
		end
	end
	return true
end
