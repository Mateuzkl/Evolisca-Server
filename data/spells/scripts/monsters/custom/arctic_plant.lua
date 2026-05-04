local function getPushPosition(mypos, itspos)
	local x = mypos.x - itspos.x
	local y = mypos.y - itspos.y
	local ret = itspos
	if(x <= -1 and y <= -1) then --</\
		ret.x = ret.x + math.random(1,4)
		ret.y = ret.y + math.random(1,4)
	elseif(x == 0 and y <= -1) then --/\
		ret.y = ret.y + math.random(1,4)
	elseif(x >= 1 and y <= -1) then --/\>
		ret.x = ret.x - math.random(1,4)
		ret.y = ret.y + math.random(1,4)
	elseif(x <= -1 and y == 0) then --<
		ret.x = ret.x + math.random(1,4)
	elseif(x >= 1 and y == 0) then -->
		ret.x = ret.x - math.random(1,4)
	elseif(x <= -1 and y >= 1) then --\/<
		ret.x = ret.x + math.random(1,4)
		ret.y = ret.y - math.random(1,4)
	elseif(x == 0 and y >= 1) then --\/
		ret.y = ret.y - math.random(1,4)
	else --\/>
		ret.x = ret.x - math.random(1,4)
		ret.y = ret.y - math.random(1,4)
	end
	local block_creature = getTopCreature(ret)
	if(block_creature and block_creature.uid > 0) then
		return nil
	end
	if(not isPosRealAndFree(ret, target)) then
		return false
	end	
	local tile = getTileThingByPos({x=ret.x, y=ret.y, z=ret.z, stackpos=0})
	if(tile and tile.uid > 0 and not getTileInfo({x=ret.x, y=ret.y, z=ret.z}).protection) then		
		return ret
	end
	return false
end

function onCastSpell(cid, var)
	--x y
	-- doSendDistanceShoot(thingPos(cid), thingPos(pid), 28)
	local centerPos = thingPos(cid)
	local specs = getSpectators(centerPos, 2, 2, false)
	if(specs and #specs >= 1) then
		for _, pid in ipairs(specs) do
			if(isPlayer(pid)) then
				if(math.random(1,100) > 50) then
					local new_pos = getPushPosition(centerPos, thingPos(pid))
					if((new_pos ~= false) and (new_pos ~= nil) and new_pos.x > 0) then
						doSendDistanceShoot(centerPos, thingPos(pid), 31)	
						doSendDistanceShoot(thingPos(pid), new_pos, 4)
						doTeleportThing(pid, new_pos, true, true)		
						doSendDistanceShoot(centerPos, thingPos(pid), 31, pid)	
						doSendDistanceShoot(thingPos(pid), new_pos, 4, pid)
						local max_dmg = getCreatureMaxHealth(pid)
						if(isMage(pid)) then
							max_dmg = max_dmg + getCreatureMaxMana(pid) * 0.8
						else
							max_dmg = max_dmg + getCreatureMaxMana(pid) * 0.1
						end

						max_dmg = max_dmg * 0.8

						doTargetCombatHealth(cid, pid, COMBAT_PHYSICALDAMAGE, -1, -(max_dmg), CONST_ME_HITBYPOISON)
					end
				else
					doSendMagicEffect(thingPos(pid), 21)
				end
			end
		end
	end
	return true
end
