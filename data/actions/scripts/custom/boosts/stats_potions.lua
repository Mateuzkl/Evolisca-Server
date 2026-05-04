local config = {
	[45938] = {	-- damage increase potion
		time_storgae = PlayerStorageKeys.damage_increase_potion_time,
		time = 60 * 60,   -- 1 hour
		level_to_use = 2000,
		msg = "You gain an extra 10% damage increase for 1 hour, with a 2-hour cooldown."
	},
	[45939] = {	-- damage reduction potion
		time_storgae = PlayerStorageKeys.damage_reduction_potion_time,
		time = 60 * 60,   -- 1 hour 
		level_to_use = 2000,
		msg = "You gain an extra 10% damage reduction for 1 hour, with a 2-hour cooldown."
	},
	[45940] = {	-- healing increase potion
		time_storgae = PlayerStorageKeys.healing_rune_increase_potion_time,
		time = 60 * 60,   -- 1 hour 
		level_to_use = 2000,
		msg = "You gain an extra 15% healing boost for 1 hour, with a 2-hour cooldown."
	},
	[45944] = {	-- mana increase potion
		time_storgae = PlayerStorageKeys.damage_penetration_potion_time,
		time = 60 * 60,   -- 1 hour 
		level_to_use = 2000,
		msg = "You gain an extra 10% damage penetration for 1 hour, with a 2-hour cooldown."
	},
	[45941] = {	-- attack speed potion
		time_storgae = PlayerStorageKeys.attack_speed_potion_time,
		time = 60 * 60,   -- 1 hour 
		level_to_use = 2000,
		msg = "You gain an extra 10% attack speed for 1 hour with 2 hour cooldown."
	},
	cooldown_storage = PlayerStorageKeys.potions_cooldown,
	cooldown_time = 2 * 60 * 60,   -- 2 hour cooldown
	use_storage = PlayerStorageKeys.stats_potions_use
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		if getPlayerStorageValue(cid, config.cooldown_storage) >= os.time() then
			local c_d = timeString(getPlayerStorageValue(cid, config.cooldown_storage) - os.time())
    		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, you're on cooldown. You can try again in "..c_d.." to use another potion.")
    	end
    	local item_id = config[item.id]
    	if getPlayerLevel(cid) < item_id.level_to_use then
    		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough level, the required level is 2000.")
    	end
    	local value = getPlayerStorageValue(cid, config.use_storage)
    	if item_id then
    		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_MAGIC_RED)
    		doPlayerSetStorageValue(cid, item_id.time_storgae, math.floor(os.time() + item_id.time))
    		doPlayerSetStorageValue(cid, config.cooldown_storage, math.floor(os.time() + config.cooldown_time + item_id.time))
    		doCreatureSay(cid, item_id.msg, TALKTYPE_MONSTER, cid)
    		setPlayerStorageValue(cid, config.use_storage, value + 1)
    		doRemoveItem(item.uid, 1)
		end
	end
end
