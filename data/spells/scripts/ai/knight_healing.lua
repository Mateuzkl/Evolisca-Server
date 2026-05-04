local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_DIVINE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

function onCastSpell(cid, var)
	if(getCreatureHealth(cid) >= getCreatureMaxHealth(cid) * 0.9) then
		return true
	end

	if(getCreatureHealth(cid) < (getCreatureMaxHealth(cid) * 0.9)) then
		doCreatureAddHealth(cid, math.random(5000, 9000), CONST_ME_MAGIC_GREEN, COLOR_GREEN)
	end

	return true
end 
