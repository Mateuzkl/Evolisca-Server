local first_combat = createCombatObject()
setCombatParam(first_combat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(first_combat, COMBAT_PARAM_EFFECT, CONST_ME_PURPLEENERGY)

local area = createCombatArea(
	{
		{0, 0, 0, 0, 0},
		{0, 1, 1, 1, 0},
		{0, 1, 2, 1, 0},
		{0, 1, 1, 1, 0},
		{0, 0, 0, 0, 0}
	}
)
setCombatArea(first_combat, area)

function onTargetCreature(cid, target) 
	if(isPlayer(target)) then
		return doStunCreature(target, 3000)
	end
	return true
end

setCombatCallback(first_combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local second_combat = createCombatObject()
setCombatParam(second_combat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(second_combat, COMBAT_PARAM_EFFECT, CONST_ME_PURPLEENERGY)

local area = createCombatArea(
	{
		{0, 1, 1, 1, 0},
		{1, 0, 0, 0, 1},
		{1, 0, 2, 0, 1},
		{1, 0, 0, 0, 1},
		{0, 1, 1, 1, 0}
	}
)
setCombatArea(second_combat, area)

function onTargetCreature(cid, target) 
	if(isPlayer(target)) then
		return doStunCreature(target, 2000)
	end
	return true
end

setCombatCallback(second_combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")


local third_combat = createCombatObject()
setCombatParam(third_combat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(third_combat, COMBAT_PARAM_EFFECT, CONST_ME_PURPLEENERGY)

local area = createCombatArea(
	{
		{0, 0, 1, 1, 1, 0, 0},
		{0, 1, 0, 0, 0, 1, 0},
		{1, 0, 0, 0, 0, 0, 1},
		{1, 0, 0, 2, 0, 0, 1},
		{1, 0, 0, 0, 0, 0, 1},
		{0, 1, 0, 0, 0, 1, 0},
		{0, 0, 1, 1, 1, 0, 0}
	}
)
setCombatArea(third_combat, area)

function onTargetCreature(cid, target) 
	if(isPlayer(target)) then
		return doStunCreature(target, 1000)
	end
	return true
end

setCombatCallback(third_combat, CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local function doDelayedLizardCombat(cid, combat, var)
	if(isCreature(cid)) then
		doCombat(cid, combat, var)
	end
	return true
end

function onCastSpell(cid, var)
	doCombat(cid, third_combat, var)
	addEvent(doDelayedLizardCombat, 500, cid, second_combat, var)
	addEvent(doDelayedLizardCombat, 1000, cid, first_combat, var)
	return true
end
