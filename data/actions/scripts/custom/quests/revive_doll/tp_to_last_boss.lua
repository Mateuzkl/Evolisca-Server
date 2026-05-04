local config = {
	[23585] = {
		storage = PlayerStorageKeys.revive_doll_last_room_wall
	},
	[23586] = {
		storage = PlayerStorageKeys.revive_doll_last_room_wall1
	},
	[23587] = {
		storage = PlayerStorageKeys.revive_doll_last_room_wall2
	},
	[23588] = {
		storage = PlayerStorageKeys.revive_doll_last_room_wall3
	},
	[23589] = {
		storage = PlayerStorageKeys.revive_doll_last_room_wall4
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
