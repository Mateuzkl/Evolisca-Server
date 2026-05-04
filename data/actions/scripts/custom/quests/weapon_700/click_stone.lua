local config = {
	[15289] = {
		storage = PlayerStorageKeys.weapon_700_stone_1
	},
	[15288] = {
		storage = PlayerStorageKeys.weapon_700_stone_2
	},
	message = "You have touched the stone."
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
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already touched this stone.")
				doSendMagicEffect(getThingPos(cid), 2)
			end
		end
	end
	return true
end
