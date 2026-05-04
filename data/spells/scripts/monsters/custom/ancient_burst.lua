local warning_combat = createCombatObject()
setCombatParam(warning_combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(warning_combat, COMBAT_PARAM_EFFECT, 141)

local area = createCombatArea(
	{
		{1, 1, 1, 1, 1},
		{1, 1, 1, 1, 1},
		{1, 1, 3, 1, 1},
		{1, 1, 1, 1, 1},
		{1, 1, 1, 1, 1}
	}
)
setCombatArea(warning_combat, area)

local hit_combat = createCombatObject()
setCombatParam(hit_combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(hit_combat, COMBAT_PARAM_EFFECT, 137)

function onTargetCreature(cid, target) 
	if(isPlayer(target)) then
		doStunCreature(target, 1000)
		doTargetCombatHealth(cid, target, COMBAT_TRUEDAMAGE, -1600, -2600, CONST_ME_MAGIC_RED)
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

local function doDelayedScarabCombat(cid, combat, var)
	if(isCreature(cid)) then
		doCombat(cid, combat, var)
	end
	return true
end

function onCastSpell(cid, var)
		local specs = getSpectators(thingPos(cid), 6, 6, false)
		if(specs ~= nil) then
			local target = nil
			for _, pid in ipairs(specs) do
				if(isPlayer(pid)) then
					if(target == nil) then
						target = pid
					else
						if(math.random(1,#specs) == 1) then
							target = pid
						end
					end
				end
			end
			if(target == nil) then
				return true
			end
			local var_pos = positionToVariant(thingPos(target))
			local result = doCombat(cid, warning_combat, var_pos)
			if(result) then	
				addEvent(doDelayedScarabCombat, 1500, cid, hit_combat, var_pos)
			end
	end
	return true
end
