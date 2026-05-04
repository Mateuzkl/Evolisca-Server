local function getPushPosition(mypos, itspos)
	local x = mypos.x - itspos.x
	local y = mypos.y - itspos.y
	local ret = itspos
	if(x <= -1 and y <= -1) then --</\
		ret.x = ret.x + math.random(1,3)
		ret.y = ret.y + math.random(1,3)
	elseif(x == 0 and y <= -1) then --/\
		ret.y = ret.y + math.random(1,3)
	elseif(x >= 1 and y <= -1) then --/\>
		ret.x = ret.x - math.random(1,3)
		ret.y = ret.y + math.random(1,3)
	elseif(x <= -1 and y == 0) then --<
		ret.x = ret.x + math.random(1,3)
	elseif(x >= 1 and y == 0) then -->
		ret.x = ret.x - math.random(1,3)
	elseif(x <= -1 and y >= 1) then --\/<
		ret.x = ret.x + math.random(1,3)
		ret.y = ret.y - math.random(1,3)
	elseif(x == 0 and y >= 1) then --\/
		ret.y = ret.y - math.random(1,3)
	else --\/>
		ret.x = ret.x - math.random(1,3)
		ret.y = ret.y - math.random(1,3)
	end
	local block_creature = getTopCreature(ret)
	if(block_creature and block_creature.uid > 0) then
		return false
	end
	local tile = getTileThingByPos({x=ret.x, y=ret.y, z=ret.z})
	if(tile.uid > 0 and (not hasProperty(tile.uid, CONST_PROP_BLOCKINGANDNOTMOVEABLE) and not hasProperty(tile.uid, CONST_PROP_BLOCKPATHFIND))) then
		return ret
	end
	return false
end

local condition = createConditionObject(CONDITION_DRUNK)
setConditionParam(condition, CONDITION_PARAM_TICKS, 1000 * 15)

local disable = createConditionObject(CONDITION_PACIFIED)
setConditionParam(disable, CONDITION_PARAM_TICKS, 10000)

local exh = createConditionObject(CONDITION_SPELLCOOLDOWN)
setConditionParam(exh, CONDITION_PARAM_TICKS, 10000)
setConditionParam(exh, CONDITION_PARAM_SUBID, 1)


function doRepeatEffect(pid, count)
	if(isPlayer(pid)) then
		doSendMagicEffect(thingPos(pid), 32)
		doSendAnimatedText(thingPos(pid), "Disabled!", COLOR_RED)
		if(count > 0) then
			addEvent(doRepeatEffect, 1000, pid, count - 1)
		end
	end
	return true
end

function onCastSpell(cid, var)
	--x y
	-- doSendDistanceShoot(thingPos(cid), thingPos(pid), 28)
	local centerPos = thingPos(cid)
	local specs = getSpectators(centerPos, 7, 2, false)
	if(specs and #specs >= 1) then
		for _, pid in ipairs(specs) do
			if(isPlayer(pid)) then
				if(math.random(1,100) > 30) then
					local new_pos = getPushPosition(centerPos, thingPos(pid))
					if((new_pos ~= false) and new_pos.x > 0) then
						doSendDistanceShoot(centerPos, thingPos(pid), 31)	
						doSendDistanceShoot(thingPos(pid), new_pos, 4)
						doTeleportThing(pid, new_pos, true, true)		
						doSendDistanceShoot(centerPos, thingPos(pid), 31, pid)	
						doSendDistanceShoot(thingPos(pid), new_pos, 4, pid)
						doTargetCombatHealth(cid, pid, COMBAT_FIREDAMAGE, -1, -(getCreatureMaxHealth(pid)/3), CONST_ME_FIREAREA)
					end
				end
				if(math.random(1,100) > 40) then
					doAddCondition(pid, condition)
					doSendMagicEffect(thingPos(pid), 21)
				end
				if(math.random(1,100) > 45) then
					if(not getCreatureCondition(cid, CONDITION_PACIFIED)) then
						doAddCondition(pid, disable)
						doSendMagicEffect(thingPos(pid), 32)
						doSendAnimatedText(thingPos(pid), "Disabled!", COLOR_RED)
						addEvent(doRepeatEffect, 1000, pid, 9)
					end
				end
				doAddCondition(pid, exh)
			end
		end
	end
	return true
end
