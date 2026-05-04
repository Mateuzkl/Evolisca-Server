local config = {
	[23580] = {
		storage = PlayerStorageKeys.revive_doll_snake_worm
	},
	[23581] = {
		storage = PlayerStorageKeys.revive_doll_snake_worm1
	},
	[23582] = {
		storage = PlayerStorageKeys.revive_doll_snake_worm2
	},
	[23583] = {
		storage = PlayerStorageKeys.revive_doll_snake_worm3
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
				doPlayerAddItem(cid, 45752, 1, false)
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already touched the anvil.")
				doSendMagicEffect(getThingPos(cid), 2)
			end
		end
	end
	return true
end
