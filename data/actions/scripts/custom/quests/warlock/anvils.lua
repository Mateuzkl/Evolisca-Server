local config = {
	[15284] = {
		storage = PlayerStorageKeys.first_anvil_warlock_quest_storage
	},
	[15285] = {
		storage = PlayerStorageKeys.second_anvil_warlock_quest_storage
	},
	[15286] = {
		storage = PlayerStorageKeys.third_anvil_warlock_quest_storage
	},
	[15287] = {
		storage = PlayerStorageKeys.fourth_anvil_warlock_quest_storage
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
