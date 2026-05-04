local fake_combat = createCombatObject()
setCombatParam(fake_combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(fake_combat, COMBAT_PARAM_EFFECT, CONST_ME_GROUNDSHAKER)

local area = createCombatArea(
	{
		{0, 0, 0, 0, 0},
		{0, 1, 1, 1, 0},
		{0, 1, 2, 1, 0},
		{0, 1, 1, 1, 0},
		{0, 0, 0, 0, 0}
	}
)
setCombatArea(fake_combat, area)


local earthquake = createCombatObject()
setCombatParam(earthquake, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(earthquake, COMBAT_PARAM_EFFECT, CONST_ME_GROUNDSHAKER)

local area = createCombatArea(
	{
		{0, 0, 0, 0, 0},
		{0, 1, 1, 1, 0},
		{0, 1, 2, 1, 0},
		{0, 1, 1, 1, 0},
		{0, 0, 0, 0, 0}
	}
)
setCombatArea(earthquake, area)

function onTargetCreature(cid, target) 
	if(isPlayer(target)) then
		doTargetCombatHealth(cid, target, COMBAT_PHYSICALDAMAGE, -32000, -45000, CONST_ME_GROUNDSHAKER)
	end
	return true
end

setCombatCallback(earthquake, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")


local function doEarthquake(cid, var, round)
	if(not isCreature(cid)) then
		return false
	end

	if(round == 1) then
		doCombat(cid, fake_combat, var)
		addEvent(doEarthquake, 500, cid, var, round + 1)
	elseif(round == 2) then
		doCombat(cid, fake_combat, var)
		addEvent(doEarthquake, 500, cid, var, round + 1)
	elseif(round == 3) then
		doCombat(cid, earthquake, var)
		addEvent(doEarthquake, 500, cid, var, round + 1)
	elseif(round == 4) then
		doCombat(cid, earthquake, var)
		addEvent(doEarthquake, 500, cid, var, round + 1)
	else
		doCombat(cid, earthquake, var)
	end

	return true
end

function onCastSpell(cid, var)	
	doEarthquake(cid, var, 1)
	return true
end
