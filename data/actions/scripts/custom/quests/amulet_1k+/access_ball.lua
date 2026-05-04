local config = {
	gn_id = 2157,
	gn_amount = 100,
	item_id = 40407,
	amount = 50,
	storage = PlayerStorageKeys.amulet_1k_access_boss
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		if getPlayerStorageValue(cid, config.storage) < 1 then
			if getPlayerItemCount(cid, config.gn_id) >= config.gn_amount and getPlayerItemCount(cid, config.item_id) >= config.amount then
				doPlayerRemoveItem(cid, config.gn_id, config.gn_amount)
				doPlayerRemoveItem(cid, config.item_id, config.amount)
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have successfully gained access, and now you can summon the boss.")
				setPlayerStorageValue(cid, config.storage, 1)
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to get 100 gold nuggets and 50 star coins to obtain the access.")
				doSendMagicEffect(getThingPos(cid), 2)
			end
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have the access.")
			doSendMagicEffect(getThingPos(cid), 2)
		end
	end
	return true
end
