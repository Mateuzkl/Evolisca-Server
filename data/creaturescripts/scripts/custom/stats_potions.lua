local config = {
	damage_increase_extra_amount = 10,	-- 10% extra bonus
	damage_reduction_extra_amount = 10,	-- 10% extra bonus
	attack_speed_extra_amount = 10,	-- 10% extra bonus
	healing_rune_increase_extra_amount = 15,	-- 15% extra bonus
	damage_penetration_extra_amount = 10,	-- 10% extra bonus
	normal_amount = 0
}

function onThink(cid)
	if isPlayer(cid) then
		if getPlayerStorageValue(cid, PlayerStorageKeys.damage_increase_potion_time) >= os.time() then	-- damage increase
			doPlayerSetStorageValue(cid, PlayerStorageKeys.increase_damage_potion, config.damage_increase_extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.increase_damage_potion, config.normal_amount)
		end

		if getPlayerStorageValue(cid, PlayerStorageKeys.damage_reduction_potion_time) >= os.time() then	-- damage reduction
			doPlayerSetStorageValue(cid, PlayerStorageKeys.reduction_damage_potion, config.damage_reduction_extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.reduction_damage_potion, config.normal_amount)
		end
		
		if getPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_potion_time) >= os.time() then	-- attack speed
			doPlayerSetStorageValue(cid, PlayerStorageKeys.attack_speed_potion, config.attack_speed_extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.attack_speed_potion, config.normal_amount)
		end

		if getPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase_potion_time) >= os.time() then	-- healing increase
			doPlayerSetStorageValue(cid, PlayerStorageKeys.healing_precent_increase_potion, config.healing_rune_increase_extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.healing_precent_increase_potion, config.normal_amount)
		end

		if getPlayerStorageValue(cid, PlayerStorageKeys.damage_penetration_potion_time) >= os.time() then	-- damage penetration
			doPlayerSetStorageValue(cid, PlayerStorageKeys.damage_penetration_potion, config.damage_penetration_extra_amount)
		else
			doPlayerSetStorageValue(cid, PlayerStorageKeys.damage_penetration_potion, config.normal_amount)
		end

	end
	return true
end
