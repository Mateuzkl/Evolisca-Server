function onCastSpell(cid, var)

	 local min = 2398+1100+(2500 / 4) + (50 * 4) * 1
    local max = 2605+1100+(2500 / 4) + (50 * 5) * 1.5


	local paladin_min = 5.5*(2500*1.2 + 50*2)+1100
    local paladin_max = 7.5*(2500*1.2 + 50*2)+1100
		doCreatureAddHealth(cid, math.ceil(math.random(paladin_min, paladin_max)))

		doCreatureAddMana(cid, math.ceil(math.random(min, max)))

	return true
end 
