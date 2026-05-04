local config = {
	loginMessage = getConfigValue('loginMessage'),
	useFragHandler = getBooleanFromString(getConfigValue('useFragHandler'))
}

function onLogin(cid)
local test = {
   name = "dungeon",
   duration = 0
}
doSendPlayerExtendedOpcode(cid,136, json.encode({action = "start", data = test}))
	if getPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_paper_use) >= 1 and getPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_reset_npc_talent) <= 0 then
		setPlayerStorageValue(cid, PlayerStorageKeys.jungle_warrior_bonus_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.tortoise_attr_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_reset_npc_talent, 1)
end

	onLoginClean(cid)
	if getPlayerStorageValue(cid, PlayerStorageKeys.jail_time) >= os.time() then
			local jail_pos = {x = 955, y = 1334, z = 7}
			doTeleportThing(cid, jail_pos, false)
			doSendMagicEffect(getPlayerPosition(cid), 10)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been teleported back to jail to complete your time there.")
		end
	if getPlayerLevel(cid) >= 1100 then
		setPlayerStorageValue(cid, PlayerStorageKeys.non_pvp_storage, 0)
	end
	doCreatureSetStorage(cid, PlayerStorageKeys.attack_speed_spell, 0)
	doCreatureSetStorage(cid, 872315, 6) -- mana leech chance
	doCreatureSetStorage(cid, 872313, 6) -- life leech chance
	if(getCreatureStorage(cid, PlayerStorageKeys.player_in_dungeon) > 0) then
        doCreatureSetStorage(cid, PlayerStorageKeys.player_run_dungeon, 0)
        doCreatureSetStorage(cid, PlayerStorageKeys.player_in_dungeon, 0)
        doCreatureSetStorage(cid, PlayerStorageKeys.time_in_dungeon, 0)
        doTeleportToTemple(cid)
    end

    if(getCreatureStorage(cid, PlayerStorageKeys.in_daily_reward) > 0) then
       doPlayerSetStorageValue(cid, PlayerStorageKeys.in_daily_reward, 0)
       doTeleportToTemple(cid)
    end
    
	  local dayNow = os.date("%d")
        local todayStorage = getCreatureStorage(cid, PlayerStorageKeys.what_is_task_repeat_date)
         if (tonumber(dayNow) ~=  tonumber(todayStorage)) then
            doCreatureSetStorage(cid, PlayerStorageKeys.what_is_task_repeat_date, dayNow) 
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_again, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_chest, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.dungeons_Today, 0) 
            for i = 48951, 49050 do
            doCreatureSetStorage(cid, i, 0)
        end
    end
	setPlayerStorageValue(cid, 378627, 1) -- temple in modalwindow
	setPlayerStorageValue(cid, 378628, 1) -- tasker in modalwindow
	setPlayerStorageValue(cid, 378629, 1) -- quests room in modalwindow

	if getAccountStorageValue(getPlayerAccountId(cid), 678666) > os.time(t) then
doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your Golden Account will ends in "..timeString(getGoldenAccountLength(cid))..".")
       doPlayerSetStorageValue(cid, PlayerStorageKeys.GoldenAccount_extera_exp, 1)
   else
   	doPlayerSetStorageValue(cid, PlayerStorageKeys.GoldenAccount_extera_exp, 0)
    end

	if(getCreatureStorage(cid, PlayerStorageKeys.in_daily_reward) > 0) then
       doPlayerSetStorageValue(cid, PlayerStorageKeys.in_daily_reward, 0)
    end
	doSetPlayerCanLogout(cid, true)
	setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_fish, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_spell, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_fish, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_spell, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_fish, 0)
	doPlayerSetStorageValue(cid, PlayerStorageKeys.critical_damage_spell, 0)	
   doPlayerSetStorageValue(cid, PlayerStorageKeys.consumable_spell, 0)
	doPlayerOpenChannel(cid, 9)
	doPlayerOpenChannel(cid, 10)
	doPlayerOpenChannel(cid, 11)
	doPlayerOpenChannel(cid, 12)
--	doPlayerOpenChannel(cid, 13)
	local percents = getCreatureStorage(cid, PlayerStorageKeys.show_precent)
	if(percents >= 1) then
		doSetPlayerShowPercents(cid, true)
	end
	local damage_info = getCreatureStorage(cid, PlayerStorageKeys.show_damage) 
	if(damage_info <= 0) then
	doPlayerSetShowDamage(cid, 1)
	end
	-- teleport players to temple if premium end
	if isPlayer(cid) and isPremium(cid) then
		setPlayerStorageValue(cid, PlayerStorageKeys.teleport_to_temple_after_premium, 1)
	elseif isPlayer(cid) and (not isPremium(cid)) and getPlayerStorageValue(cid, PlayerStorageKeys.teleport_to_temple_after_premium) == 1 then
		doTeleportThing(cid, getPlayerMasterPos(cid))
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "[Premium] Your are teleported to temple and your auto loot list cleared because your account isn't premium anymore.")
		setPlayerStorageValue(cid, PlayerStorageKeys.teleport_to_temple_after_premium, -1)
		setPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT, stringifyTable({})) -- clear auto loot list
		setPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS, 0) -- clear auto loot slots
	end
	
	if(getBooleanFromString(getConfigValue('accountManager')) == false) then
		if (getCreatureName(cid) == "Account Manager") then
			return doRemoveCreature(cid, true)
		end
	end

	local loss = getConfigValue('deathLostPercent')
	if(loss ~= nil and getPlayerStorageValue(cid, "bless") ~= 5) then
		doPlayerSetLossPercent(cid, PLAYERLOSS_EXPERIENCE, loss * 10)
	end

	if(getPlayerStorageValue(cid, "death_bless") == 1) then
		local t = {PLAYERLOSS_EXPERIENCE, PLAYERLOSS_SKILLS, PLAYERLOSS_ITEMS, PLAYERLOSS_CONTAINERS}
		for i = 1, #t do
			doPlayerSetLossPercent(cid, t[i], 100)
		end
		setPlayerStorageValue(cid, "death_bless", 0)
	end

	local accountManager = getPlayerAccountManager(cid)
	if(accountManager == MANAGER_NONE) then
		local lastLogin, str = getPlayerLastLoginSaved(cid), config.loginMessage
		if(lastLogin > 0) then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, str)
			str = "Your last visit was on " .. os.date("%a %b %d %X %Y", lastLogin) .. "."
		else
			str = str .. " Please choose your outfit."
			doPlayerSendOutfitWindow(cid)
		end

		doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, str)
	elseif(accountManager == MANAGER_NAMELOCK) then
		addEvent(valid(doCreatureSay), 500, cid, "Hello, it appears that your character has been locked for name violating rules, what new name would you like to have?", TALKTYPE_PRIVATE_NP, true, cid)
	elseif(accountManager == MANAGER_ACCOUNT) then
		addEvent(valid(doCreatureSay), 500, cid, "Hello, type {account} to manage your account. If you would like to start over, type {cancel} anywhere.", TALKTYPE_PRIVATE_NP, true, cid)
	else
		addEvent(valid(doCreatureSay), 500, cid, "Hello, type {account} to create an account or {recover} to recover an account.", TALKTYPE_PRIVATE_NP, true, cid)
	end

	if(not isPlayerGhost(cid)) then
		doSendMagicEffect(getCreaturePosition(cid), CONST_ME_TELEPORT)
	end

	registerCreatureEvent(cid, "Idle")
	registerCreatureEvent(cid, "Mail")
	if(getPlayerOperatingSystem(cid) >= CLIENTOS_OTCLIENT_LINUX) then
		registerCreatureEvent(cid, "ExtendedOpcode")
	end

	registerCreatureEvent(cid, "ReportBug")
	if(config.useFragHandler) then
		registerCreatureEvent(cid, "SkullCheck")
	end
	onLoginTitles(cid)
	registerCreatureEvent(cid, "daily_task_npc")
	registerCreatureEvent(cid, "little_devil_task")
	registerCreatureEvent(cid, "daily_serpent_spawn")
	registerCreatureEvent(cid, "daily_reward_module")
	registerCreatureEvent(cid, "chakoya_tribewarden_mission")
	registerCreatureEvent(cid, "crystal_spider_boss")
	registerCreatureEvent(cid, "crystal_spider_boss_mission")
	registerCreatureEvent(cid, "gabriel_jungle_cores")
	registerCreatureEvent(cid, "gabriel_rorc")
	registerCreatureEvent(cid, "xhioylong_demon_visco")
	registerCreatureEvent(cid, "xhioylong_meghanada")
	registerCreatureEvent(cid, "xhioylong_shenlong")
	registerCreatureEvent(cid, "barbarians")
	registerCreatureEvent(cid, "seacrest_serpent")
	registerCreatureEvent(cid, "boogys")
	registerCreatureEvent(cid, "mercenarys")
	registerCreatureEvent(cid, "target_last_man_standing_event")
	registerCreatureEvent(cid, "statschange_last_man_standing_event")
	registerCreatureEvent(cid, "mutated_visco_2k_talent")
	registerCreatureEvent(cid, "talentQuestFix")
	registerCreatureEvent(cid, "acid_hydra_2k_talent")
	registerCreatureEvent(cid, "lost_soul_2k_talent")
	registerCreatureEvent(cid, "primeval_chieftain_2k_talent")
	registerCreatureEvent(cid, "kill_random_mobs")
	registerCreatureEvent(cid, "war_golem_mission")
	registerCreatureEvent(cid, "dolls_module")
	registerCreatureEvent(cid, "auto_loot_module")
	registerCreatureEvent(cid, "killcreature")
	registerCreatureEvent(cid, "titlesManager")
	registerCreatureEvent(cid, "player_attack_zone")
	registerCreatureEvent(cid, "changesex")
	registerCreatureEvent(cid, "dailyThink")
	registerCreatureEvent(cid, "waypointsSys")
	registerCreatureEvent(cid, "dailyrewardSys")
	registerCreatureEvent(cid, "bosstaskSys")
	registerCreatureEvent(cid, "dollbosstaskSys")
	registerCreatureEvent(cid, "on_item_look")
	registerCreatureEvent(cid, "bog_raider")
	registerCreatureEvent(cid, "infernalist")
	registerCreatureEvent(cid, "death_mage")
	registerCreatureEvent(cid, "mage_lizards_chosen")
	registerCreatureEvent(cid, "freeblessing")
	registerCreatureEvent(cid, "kill_boss_reward")
	registerCreatureEvent(cid, "MoveItemDepotReward")
	registerCreatureEvent(cid, "nightstinger_mount_mission")
	registerCreatureEvent(cid, "secure_pvp_check")
	registerCreatureEvent(cid, "killtasks")
	registerCreatureEvent(cid, "rotworm_missions")
	registerCreatureEvent(cid, "warlock_task")
	registerCreatureEvent(cid, "banshee_task")
	registerCreatureEvent(cid, "dungeaon")
	registerCreatureEvent(cid, "mounts_tame")
	registerCreatureEvent(cid, "footprintsopc")
	registerCreatureEvent(cid, "leaveparty")
	registerCreatureEvent(cid, "dungeaon_counter")
	registerCreatureEvent(cid, "GuildEvents")
	registerCreatureEvent(cid, "spawn_for_time")
	registerCreatureEvent(cid, "boss_opcode")
	registerCreatureEvent(cid, "TargetNpc")
	registerCreatureEvent(cid, "shop_opcode")
	registerCreatureEvent(cid, "max_health_mana_bonus")
	registerCreatureEvent(cid, "craft_opcode")
	registerCreatureEvent(cid, "blackbeard_the_ruthless")
	registerCreatureEvent(cid, "market_opcode")
	registerCreatureEvent(cid, "rahemos_mission")
	registerCreatureEvent(cid, "frazzlemaw_mission")
	registerCreatureEvent(cid, "bank_opcode")
	registerCreatureEvent(cid, "golden_lord")
	registerCreatureEvent(cid, "gift_for_donator")
	registerCreatureEvent(cid, "royal_man")
	registerCreatureEvent(cid, "PlayerDeath")
	registerCreatureEvent(cid, "retro_outfit_windo")
	registerCreatureEvent(cid, "ise_boss")
	registerCreatureEvent(cid, "dreadlord_azazel_boss")
	registerCreatureEvent(cid, "dark_sorcerer_mission")
	registerCreatureEvent(cid, "tooltipOpcode")
	registerCreatureEvent(cid, "KillingInTheNameOf")
	registerCreatureEvent(cid, "inspectionOpcode")
	registerCreatureEvent(cid, "AdvanceSave")
	registerCreatureEvent(cid, "guildmembersonlook")
	registerCreatureEvent(cid, "recordIp")
	registerCreatureEvent(cid, "PlayerThrow")
	registerCreatureEvent(cid, "exp_rate")
	registerCreatureEvent(cid, "First_items")
	registerCreatureEvent(cid, "auto_loot")
	registerCreatureEvent(cid, "loot_rate")
	registerCreatureEvent(cid, "register_events")
	registerCreatureEvent(cid, "PlayerTrade")
	registerCreatureEvent(cid, "first_login_storage")
	registerCreatureEvent(cid, "wailing_widow")
	registerCreatureEvent(cid, "reset_talent_login")
	registerCreatureEvent(cid, "store_opcode")
	registerCreatureEvent(cid, "icon_opcode")
	registerCreatureEvent(cid, "global_boosted")
	registerCreatureEvent(cid, "staminatraining")
	registerCreatureEvent(cid, "draken_warmaster_task")
	registerCreatureEvent(cid, "task_module")
	registerCreatureEvent(cid, "bosses_bar")
	registerCreatureEvent(cid, "rewardLogin")
    registerCreatureEvent(cid, "rewardLogout")
    registerCreatureEvent(cid, "demon_visco")

	doCreatureSetStorage(cid, "save", (os.time() + 120))
	return true
end
