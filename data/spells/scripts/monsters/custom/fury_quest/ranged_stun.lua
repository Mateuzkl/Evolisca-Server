local distanceCombat = createCombatObject()
setCombatParam(distanceCombat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(distanceCombat, COMBAT_PARAM_EFFECT, CONST_ME_PURPLEENERGY)
setCombatParam(distanceCombat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_SUDDENDEATH)

function onCastSpell(cid, var)
	local player = variantToNumber(var)
	if(isPlayer(player)) then
		doStunCreature(player, 500)
		doCombat(cid, distanceCombat, var)
	end
	return true
end
