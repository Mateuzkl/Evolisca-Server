local function doFireShooter(tile, side)
	if(not globalExhaustion.check(10060)) then
		return true
	end

	if(tile < 25) then
		local top_pos = {x = 934, y = 1206, z = 12}
		local bot_pos = {x = 934, y = 1207, z = 12}
		local using = top_pos
		if(side == 2) then
			using = bot_pos
		end

		local my_tile = {x=using.x + tile, y=using.y, z=using.z}
		doSendDistanceShoot({x=my_tile.x - 1, y=my_tile.y, z=my_tile.z}, my_tile, CONST_ANI_FIRE)
		doSendMagicEffect(my_tile, CONST_ME_EXPLOSIONAREA)
		doSendMagicEffect(my_tile, CONST_ME_EXPLOSIONHIT)
		local hitted = getTopCreature(my_tile)
		if(hitted and isPlayer(hitted.uid)) then
			local value = getCreatureMaxHealth(hitted.uid)
			if(getPlayerVocation(hitted.uid) == 9 or getPlayerVocation(hitted.uid) == 10) then --mage
				value = value + getCreatureMana(hitted.uid)
			elseif(getPlayerVocation(hitted.uid) == 11) then --arch
				value = value + (getCreatureMana(hitted.uid) * 0.2)
			end
			local our_damage = -math.random((value / 2), value)
			doTargetCombatHealth(nil, hitted.uid, COMBAT_PHYSICALDAMAGE, our_damage, our_damage, CONST_ME_HITBYFIRE)
		end

		addEvent(doFireShooter, 1000, tile + 1, side)
	end
	return true
end

local function doLaunchFireShooter()
	if(not globalExhaustion.check(10060)) then
		return true
	end
	local side = math.random(1,2) 
	doFireShooter(1, side)
	local timers = {1000, 1500, 2000}
	addEvent(doLaunchFireShooter, timers[math.random(1, #timers)])
	return true
end

function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	--launching fire shooter, global storage 10060 (exhaust)
	local launch = true
	if(globalExhaustion.check(10060)) then
		launch = false
	end
	globalExhaustion.set(10060, 60 * 45)
	if(launch) then
		doLaunchFireShooter()
	end
	return true
end
