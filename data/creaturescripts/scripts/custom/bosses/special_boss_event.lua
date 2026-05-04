local config = {
	["Ugly"] = {
		nboss = "DeathWing",
		pos = {x = 1149, y = 944, z = 7},
		pos_spawn = {x = 30, y = 151, z = 7},
		boss_pos_check = {x = 30, y = 151, z = 7, stackpos = 253},
	},
	["DeathWing"] = {
		nboss = "Zushuka",
		pos = {x = 1149, y = 944, z = 7},
		pos_spawn = {x = 31, y = 151, z = 7},
		boss_pos_check = {x = 31, y = 151, z = 7, stackpos = 253},
	},
	["Zushuka"] = {
		nboss = "Demontor",
		pos = {x = 1149, y = 944, z = 7},
		pos_spawn = {x = 32, y = 151, z = 7},
		boss_pos_check = {x = 32, y = 151, z = 7, stackpos = 253},
	}
}

function onDeath(cid, corpse, deathList, pos)
	if isMonster(cid) then
		local boss = config[getCreatureName(cid)]
		if boss then
    		local function respawnBoss()
    			doCreateMonster(boss.nboss, boss.pos, false, true)
			end
    		addEvent(respawnBoss, 0)
    	end
    end
	return true
end
