local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_PIERCINGBOLT)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_BLOCKHIT)

local condition = createConditionObject(CONDITION_HASTE)
setConditionParam(condition, CONDITION_PARAM_TICKS, 4000)
setConditionParam(condition, CONDITION_PARAM_SPEED, -250)
setConditionParam(condition, CONDITION_PARAM_SUBID, 2)

local condition_creature = createConditionObject(CONDITION_HASTE)
setConditionParam(condition_creature, CONDITION_PARAM_TICKS, 4000)
setConditionParam(condition_creature, CONDITION_PARAM_SPEED, -120)
setConditionParam(condition_creature, CONDITION_PARAM_SUBID, 2)

local function getLongPushPosition(mypos, itspos, target)
	local x = mypos.x - itspos.x
	local y = mypos.y - itspos.y
	local ret = itspos
	if(x <= -1 and y <= -1) then --</\
		ret.x = ret.x + 1
		ret.y = ret.y + 1
	elseif(x == 0 and y <= -1) then --/\
		ret.y = ret.y + 1
	elseif(x >= 1 and y <= -1) then --/\>
		ret.x = ret.x - 1
		ret.y = ret.y + 1
	elseif(x <= -1 and y == 0) then --<
		ret.x = ret.x + 1
	elseif(x >= 1 and y == 0) then -->
		ret.x = ret.x - 1
	elseif(x <= -1 and y >= 1) then --\/<
		ret.x = ret.x + 1
		ret.y = ret.y - 1
	elseif(x == 0 and y >= 1) then --\/
		ret.y = ret.y - 1
	else --\/>
		ret.x = ret.x - 1
		ret.y = ret.y - 1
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
	local target = variantToNumber(var)
	if(isCreature(target)) then
		local push_pos = getLongPushPosition(thingPos(cid), thingPos(target), target)
		if(push_pos == nil) then ---creature
			--print('creature')
			doSendMagicEffect(thingPos(target), CONST_ME_POFF)			
			if(isPlayer(target)) then
				doAddCondition(target, condition)
			else
				doAddCondition(target, condition_creature)
			end
			
		elseif(push_pos == false) then --collide
			--print('collide')
			doSendMagicEffect(thingPos(target), CONST_ME_STUN)
			if(isPlayer(target)) then
				doStunCreature(target, 1500) 
			else
				doStunCreature(target, 3000)
			end			
		elseif(type(push_pos) == 'table' and push_pos.x ~= nil) then --push\slow
			if(isPlayer(target)) then
				doAddCondition(target, condition)
			else
				doAddCondition(target, condition_creature)
			end
			doSendMagicEffect(thingPos(target), CONST_ME_BLOCKHIT)
			doTeleportThing(target, push_pos)
			--print('slow')
		end
	else
		--print('false')
		return false
	end

	return doCombat(cid, combat, var)
end