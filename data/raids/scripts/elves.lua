local WAVES = {105, 135, 165, 200, 225, 295}

local function getWave(delay)
	for wave = 1, #WAVES do
		if(WAVES[wave] == delay) then
			return wave
		end
	end
	return 0
end

function onRaid(raidName, delay)
	--print(#getRealPlayersOnline())
	delay = delay / 1000
	local playersOnline = #getRealPlayersOnline()
	local lowers = {"raiding elf", "raiding elf scout"}
	local highers = {"raiding elf scout", "raiding elf arcanist"}
	local all = {"raiding elf", "raiding elf scout", "raiding elf arcanist"}

	local thisWave = getWave(delay)
	local tmp = 1 --max summon tries
	local spawned = false --tmp for spawned bool

	if(thisWave == 1) then		
		local amount = math.min(40, (20+playersOnline))
		for i = 1, amount do
			while(not spawned and tmp <= 10) do
				local attacker = doCreateRaidMonster(lowers[math.random(1,#lowers)], {x = math.random(907, 1109), y = math.random(934, 1114), z = 7}, raidName)
				if(attacker and isMonster(attacker)) then
					spawned = true
				end

				tmp = tmp + 1
			end

			tmp = 1
			spawned = false
		end
	elseif(thisWave == 2) then
		local amount = math.min(40, (20+playersOnline))
		for i = 1, amount do
			while(not spawned and tmp <= 10) do
				local attacker = doCreateRaidMonster(all[math.random(1,#all)], {x = math.random(907, 1109), y = math.random(934, 1114), z = 7}, raidName)
				if(attacker and isMonster(attacker)) then
					spawned = true
				end

				tmp = tmp + 1
			end

			tmp = 1
			spawned = false
		end
	elseif(thisWave >= 3 and thisWave <= 5) then
		local amount = math.min(30, (15+playersOnline))

		for i = 1, amount do
			while(not spawned and tmp <= 10) do
				local attacker = doCreateRaidMonster(all[math.random(1,#all)], {x = math.random(907, 1109), y = math.random(934, 1114), z = 7}, raidName)
				if(attacker and isMonster(attacker)) then
					spawned = true
				end

				tmp = tmp + 1
			end

			tmp = 1
			spawned = false
		end

		if(thisWave == 5) then --lizard minor bosses
			local bosses = {"Velor"}
			for i = 1, math.random(1,2) do
				while(not spawned and tmp <= 10) do
					local attacker = doCreateRaidMonster(bosses[math.random(1,#bosses)], {x = math.random(907, 1109), y = math.random(934, 1114), z = 7}, raidName)
					if(attacker and isMonster(attacker)) then
						spawned = true
					end

					tmp = tmp + 1
				end

				tmp = 1
				spawned = false
			end
		end
	else
		print("Raid "..raidName.." - Error, wrong delay scripted :"..delay)
	end

	return true
end
