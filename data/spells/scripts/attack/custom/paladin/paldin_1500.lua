local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_HOLYDAMAGE)

function onGetFormulaValues(cid, level, skill, attack)
	local min = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.17) + 1000) * 1.32
	local max = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.2) + 1000) * 1.32
	return -min, -max
end
setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local area = createCombatArea(
	{
		{0, 0, 0, 1, 0, 0, 0},
		{0, 0, 1, 1, 1, 0, 0},
		{0, 1, 1, 1, 1, 1, 0},
		{1, 1, 1, 3, 1, 1, 1},
		{0, 1, 1, 1, 1, 1, 0},
		{0, 0, 1, 1, 1, 0, 0},
		{0, 0, 0, 1, 0, 0, 0}
	}
)
setCombatArea(combat, area)

function onTargetTile(cid, pos)	
    	return doSendMagicEffect(pos, 34) and doSendDistanceShoot(thingPos(cid), pos, 37)
end
setCombatCallback(combat, CALLBACK_PARAM_TARGETTILE, "onTargetTile")

function onTargetCreature(cid, target) 	
	return doSendDistanceShoot(thingPos(cid), thingPos(target), 37) and doSendMagicEffect(thingPos(target), 34)
end

function onCastSpell(cid, var)
	doSendAuraAnimation(cid, 37, 3)
	addEvent(valid(doSendAuraAnimation), 150, cid, 37, 2)
	return doCombat(cid, combat, var)
end