function onLogin(cid)
	if isPlayer(cid) then
		if isSorcerer(cid) or isDruid(cid) then
		doPlayerSwitchManaShield(cid)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Mana shield has been turned on.")
		doSendMagicEffect(getCreaturePosition(cid), CONST_ME_LOSEENERGY)
		doSendAnimatedText(getThingPosition(cid), "ON!", COLOR_LIGHTBLUE)
	end
end

if isPlayer(cid) then
	if isSorcerer(cid) or isDruid(cid) or isPaladin(cid) then
		local state = getCreatureStorage(cid, PlayerStorageKeys.elf_npc_mission)
		local mage_increace = getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage)
		local damage_increase = getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc)
		if(state == 2 and getPlayerStorageValue(cid, PlayerStorageKeys.elf_mission_check_fix_talent) <= 0) then
		setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage, mage_increace - 1)
		setPlayerStorageValue(cid, PlayerStorageKeys.elf_mission_check_fix_talent, 1)
		setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc, damage_increase + 1)
	end
end

if isKnight(cid) then 
	local state = getCreatureStorage(cid, PlayerStorageKeys.elf_npc_mission)
		local knight_reduction = getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage)
		local damage_reduction = getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc)
		if(state == 2 and getPlayerStorageValue(cid, PlayerStorageKeys.elf_mission_check_fix_talent) <= 0) then
		setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage, knight_reduction - 1)
		setPlayerStorageValue(cid, PlayerStorageKeys.elf_mission_check_fix_talent, 1)
		setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc, damage_reduction + 1)
	end
end


-- clear last man standing storage
	if isPlayer(cid) then 	
		if getPlayerStorageValue(cid, LMS_JOIN) == 1 then
			setPlayerStorageValue(cid, LMS_JOIN, 0)
		end
		if getPlayerStorageValue(cid, LMS_isOnLMSArea) == 1 then
			setPlayerStorageValue(cid, LMS_isOnLMSArea, 0)
		end
	end

	doCreatureSetStorage(cid, PlayerStorageKeys.enter_new_island_300, 2)
	doCreatureSetStorage(cid, 44771, 0) -- reset wanda fish when login
	doCreatureSetStorage(cid, PlayerStorageKeys.attack_speed_spell, 0)

	if getCreatureStorage(cid, DUNGEON_COUNTER_STOR) == -1 then
			doCreatureSetStorage(cid, DUNGEON_COUNTER_STOR, 0)
		end
	
	if getPlayerStorageValue(cid, 350201) == -1 then
			setPlayerStorageValue(cid, 350201, 0)
		end
	if getPlayerStorageValue(cid, 350202) == -1 then
			setPlayerStorageValue(cid, 350202, 0)
		end
	if getPlayerStorageValue(cid, 350203) == -1 then
			setPlayerStorageValue(cid, 350203, 0)
		end
	if getPlayerStorageValue(cid, 350204) == -1 then
			setPlayerStorageValue(cid, 350204, 0)
		end
	if getPlayerStorageValue(cid, 350205) == -1 then
			setPlayerStorageValue(cid, 350205, 0)
		end
	if getPlayerStorageValue(cid, 350206) == -1 then
			setPlayerStorageValue(cid, 350206, 0)
		end
	if getPlayerStorageValue(cid, 350207) == -1 then
			setPlayerStorageValue(cid, 350207, 0)
		end
	if getPlayerStorageValue(cid, 350208) == -1 then
			setPlayerStorageValue(cid, 350208, 0)
		end
	if getPlayerStorageValue(cid, 350209) == -1 then
			setPlayerStorageValue(cid, 350209, 0)
		end
	if getPlayerStorageValue(cid, 350210) == -1 then
			setPlayerStorageValue(cid, 350210, 0)
		end
	if getPlayerStorageValue(cid, 350211) == -1 then
			setPlayerStorageValue(cid, 350211, 0)
		end
		if getPlayerStorageValue(cid, 350212) == -1 then
			setPlayerStorageValue(cid, 350212, 0)
		end
		if getPlayerStorageValue(cid, 350213) == -1 then
			setPlayerStorageValue(cid, 350213, 0)
		end
		if getPlayerStorageValue(cid, 350214) == -1 then
			setPlayerStorageValue(cid, 350214, 0)
		end
		if getPlayerStorageValue(cid, 350215) == -1 then
			setPlayerStorageValue(cid, 350215, 0)
		end
		if getPlayerStorageValue(cid, 350216) == -1 then
			setPlayerStorageValue(cid, 350216, 0)
		end
		if getPlayerStorageValue(cid, 350217) == -1 then
			setPlayerStorageValue(cid, 350217, 0)
		end
		if getPlayerStorageValue(cid, 350218) == -1 then
			setPlayerStorageValue(cid, 350218, 0)
		end
        if getPlayerStorageValue(cid, 350219) == -1 then
			setPlayerStorageValue(cid, 350219, 0)
		end
		if getPlayerStorageValue(cid, 350220) == -1 then
			setPlayerStorageValue(cid, 350220, 0)
		end
		if getPlayerStorageValue(cid, 350221) == -1 then
			setPlayerStorageValue(cid, 350221, 0)
		end
		if getPlayerStorageValue(cid, 350222) == -1 then
			setPlayerStorageValue(cid, 350222, 0)
		end
		if getPlayerStorageValue(cid, 350223) == -1 then
			setPlayerStorageValue(cid, 350223, 0)
		end
		if getPlayerStorageValue(cid, 350224) == -1 then
			setPlayerStorageValue(cid, 350224, 0)
		end
		if getPlayerStorageValue(cid, 350225) == -1 then
			setPlayerStorageValue(cid, 350225, 0)
		end
		if getPlayerStorageValue(cid, 350226) == -1 then
			setPlayerStorageValue(cid, 350226, 0)
		end
		if getPlayerStorageValue(cid, 350227) == -1 then
			setPlayerStorageValue(cid, 350227, 0)
		end

		 if getPlayerStorageValue(cid, PlayerStorageKeys.change_health_bar_stats) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.change_health_bar_stats, 0)
		end

			if getPlayerStorageValue(cid, PlayerStorageKeys.tin_lizzard_key) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.tin_lizzard_key, 0)
		end

		if getPlayerStorageValue(cid, PlayerStorageKeys.minotaur_dung_attr) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.minotaur_dung_attr, 0)
		end


    if getPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_from_dung_token) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_from_dung_token, 0)
		end

		if getPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check, 0)
		end


	if getPlayerStorageValue(cid, PlayerStorageKeys.jail_time) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.jail_time, 0)
		end

		if getPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_paper_use) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_paper_use, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.jail_count) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.jail_count, 0)
		end

		if getPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_mana_rune) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.upgraded_mana_rune, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_healing_rune) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.upgraded_healing_rune, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.attack_speed) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_npc) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_npc, 0)
		end


	if getPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_use_item_1) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_use_item_1, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_use_item_2) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_use_item_2, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_use_item_3) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_point_use_item_3, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.critical_chance) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.critical_chance, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.critical_damage) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.critical_damage_potion) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage_potion, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage, 0)
		end		

	if getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_orb) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_orb, 0)
		end	

	if getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_potion) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_potion, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_potion) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_potion, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.dodge) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.dodge, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_chance) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_chance, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.nexweaver_missions_how_many) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.nexweaver_missions_how_many, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_amount) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_amount, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.manaleech_chance) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.manaleech_chance, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.manaleech_amount) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.manaleech_amount, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, 0)
		end

   if getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.max_health) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.max_health, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.max_mana) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.max_mana, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.player_death_count) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.player_death_count, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.player_kill_count) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.player_kill_count, 0)
		end
		
	if getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) == -1 then
			setPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.mount_shop_talents) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.mount_shop_talents, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.outfit_shop_talents) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.outfit_shop_talents, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.dungeons_Today) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.dungeons_Today, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.dungeons_kill_counter) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.dungeons_kill_counter, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.player_in_dungeon) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.player_in_dungeon, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.number_of_kills) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.number_of_kills, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.desert_make_again) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.desert_make_again, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.survivor_make_again) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.survivor_make_again, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.holocaust_make_again) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.holocaust_make_again, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.player_run_dungeon) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.player_run_dungeon, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_damage_amount) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_damage_amount, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_time) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_time, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.mana_cost_reduction) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.mana_cost_reduction, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.player_luck) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.player_luck, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.stun_chance_talent) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.stun_chance_talent, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.online_bounes_reward_time) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.online_bounes_reward_time, 0)
		end

	if getPlayerStorageValue(cid, PlayerStorageKeys.online_bounes_reward) == -1 then
			setPlayerStorageValue(cid, PlayerStorageKeys.online_bounes_reward, 0)
		end

	if getPlayerStorageValue(cid, POINTSSTORAGE) == -1 then
			setPlayerStorageValue(cid, POINTSSTORAGE, 0)
		end

	if getPlayerStorageValue(cid, 881025) == -1 then
			setPlayerStorageValue(cid, 881025, 2)
		end
	if getPlayerStorageValue(cid, 881024) == -1 then
			setPlayerStorageValue(cid, 881024, 0)
		end


	end
	return true
end
