local config = {
	-- premium rune
	[5785] = {
		days = 2
	},
	-- premium scroll
	[40906] = {
		days = 30
	},
	max_days = 365
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		if getPlayerPremiumDays(cid) < config.max_days then
			local item_id = config[item.id]
			if item_id then
				doPlayerAddPremiumDays(cid, item_id.days)
				doRemoveItem(item.uid)
				setPlayerStorageValue(cid, PlayerStorageKeys.teleport_to_temple_after_premium, 1)
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added " .. item_id.days .. " premium days to your account.")
				setPlayerStorageValue(cid, PlayerStorageKeys.premium_days_storage, getPlayerStorageValue(cid, PlayerStorageKeys.premium_days_storage) + item_id.days)
			end
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than " .. config.max_days .. " premium days to your account.")
			doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
		end
	end
    return true
end
