local hit_combat = createCombatObject()
setCombatParam(hit_combat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(hit_combat, COMBAT_PARAM_EFFECT, CONST_ME_WATERSPLASH)

function onTargetCreature(cid, target) 
	if(isPlayer(target)) then
		doTargetCombatHealth(cid, target, COMBAT_TRUEDAMAGE, -1500, -1600, CONST_ME_MAGIC_RED)
	end
	return true
end

setCombatCallback(hit_combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local area = createCombatArea(
	{
		{0, 0, 0, 0, 0},
		{0, 1, 1, 1, 0},
		{0, 1, 3, 1, 0},
		{0, 1, 1, 1, 0},
		{0, 0, 0, 0, 0}
	}
)
setCombatArea(hit_combat, area)

function onCastSpell(cid, var)
	local cidPos = getCreaturePosition(cid)
	local spectators = getSpectators(cidPos, 7, 7, false) 
	local target = nil
	if(spectators ~= nil) then
		for _, pid in ipairs(spectators) do			
			if(isPlayer(pid)) then
				local tarPos = thingPos(pid)
				if(isSightClear(cidPos, tarPos, false)) then
					if(target == nil) then
						target = pid
					end
					if(math.random(1, #spectators) == 1) then
						target = pid
					end
				end
			end
		end
	end
	if(target ~= nil) then
		local toPos = getClosestFreeTile(cid, thingPos(target), true)
		if(not toPos) then
			return true
		end
		doSendDistanceShoot({x=cidPos.x+1, y=cidPos.y, z=cidPos.z}, toPos, CONST_ANI_ENERGYBALL)
		doSendDistanceShoot({x=cidPos.x-1, y=cidPos.y, z=cidPos.z}, toPos, CONST_ANI_ENERGYBALL)
		doSendDistanceShoot({x=cidPos.x, y=cidPos.y+1, z=cidPos.z}, toPos, CONST_ANI_ENERGYBALL)
		doSendDistanceShoot({x=cidPos.x, y=cidPos.y-1, z=cidPos.z}, toPos, CONST_ANI_ENERGYBALL)
		doSendDistanceShoot(cidPos, toPos, CONST_ANI_ENERGYBALL)
		doSendMagicEffect(toPos, CONST_ME_TELEPORT)
		doTeleportThing(cid, toPos, true)
		--print(getCreatureName(target))
		doChallengeCreature(target, cid)
		local var_pos = positionToVariant(toPos)
		doCombat(cid, hit_combat, var_pos)
	end
	return true	
end
