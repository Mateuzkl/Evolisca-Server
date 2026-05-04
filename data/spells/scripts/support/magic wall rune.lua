local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGY)
setCombatParam(combat, COMBAT_PARAM_CREATEITEM, 1497)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

function onCastSpell(cid, var)
	if getPlayerStorageValue(cid, PlayerStorageKeys.non_pvp_storage) >= 1 then
		return true
end
	local config = {
	   storage = PlayerStorageKeys.magic_wall_wild_growth_runes_exhaustion,
	   exhaustion_time = 1.2
	}
    if exhaustion.check(cid, config.storage) then
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
        return doPlayerSendCancel(cid, "You are exhausted.")
    end
    exhaustion.set(cid, config.storage, config.exhaustion_time)
	return doCombat(cid, combat, var)
end
