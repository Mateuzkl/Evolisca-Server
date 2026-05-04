local config = {
	[63550] = {
		storage = PlayerStorageKeys.first_anvil_backpack_quest_storage
	},
	[63551] = {
		storage = PlayerStorageKeys.second_anvil_backpack_quest_storage
	},
	[63552] = {
		storage = PlayerStorageKeys.third_anvil_backpack_quest_storage
	},
	[63553] = {
		storage = PlayerStorageKeys.fourth_anvil_backpack_quest_storage
	},
	[63554] = {
		storage = PlayerStorageKeys.five_anvil_backpack_quest_storage
	},
	message = "You have touched the anvil."
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		local item_uid = config[item.uid]
		if item_uid then
			if getPlayerStorageValue(cid, item_uid.storage) < 1 then
				setPlayerStorageValue(cid, item_uid.storage, 1)
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, config.message)
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_PURPLESD)
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already touched the anvil.")
				doSendMagicEffect(getThingPos(cid), 2)
			end
		end
	end
	return true
end
