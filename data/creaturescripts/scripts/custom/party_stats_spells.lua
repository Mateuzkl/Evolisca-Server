local config = {
	extra_amount = 5,	-- 5% extra bonus
	normal_amount = 0
}

function onThink(cid)
	if isPlayer(cid) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.damage_increase_party_spell_time) >= os.time() then	-- damage increase
			doPlayerSetStorageValue(cid, PlayerStorageKeys.damage_increase_party_spell, config.extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.damage_increase_party_spell, config.normal_amount)
		end
		if getPlayerStorageValue(cid, PlayerStorageKeys.damage_reduction_party_spell_time) >= os.time() then	-- damage reduction
			doPlayerSetStorageValue(cid, PlayerStorageKeys.damage_reduction_party_spell, config.extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.damage_reduction_party_spell, config.normal_amount)
		end
		if getPlayerStorageValue(cid, PlayerStorageKeys.healing_precent_increase_party_spell_time) >= os.time() then	-- attack speed
			doPlayerSetStorageValue(cid, PlayerStorageKeys.healing_precent_increase_party_spell, config.extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.healing_precent_increase_party_spell, config.normal_amount)
		end
		if getPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_party_spell_time) >= os.time() then	-- attack speed
			doPlayerSetStorageValue(cid, PlayerStorageKeys.attack_speed_party_spell, config.extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.attack_speed_party_spell, config.normal_amount)
		end
	end
	return true
end
