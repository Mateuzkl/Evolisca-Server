local config = {
	-- armoured war horse
	[9636] = {
		storage = PlayerStorageKeys.armoured_war_horse_mount_storage,
		msg = "You have got armoured war horse mount.",
		cancel_msg = "You already have armoured war horse mount.",
		mount_id = 3
	},
	-- shadow draptor
	[12506] = {
		storage = PlayerStorageKeys.shadow_draptor_mount_storage,
		msg = "You have got shadow draptor mount.",
		cancel_msg = "You already have shadow draptor mount.",
		mount_id = 4
	}
}


function onUse(cid, item, frompos, item2, topos)
	if isPlayer(cid) then
		local item_id = config[item.id]
		if getPlayerStorageValue(cid, item_id.storage) < 1 then
			setPlayerStorageValue(cid, item_id.storage, 1)
			doPlayerAddMount(cid, item_id.mount_id)
			doRemoveItem(item.uid, 1)
			doSendMagicEffect(getPlayerPosition(cid), 28)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.msg)
			addAttributePoint(cid)
		else
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.cancel_msg)
			doSendMagicEffect(getPlayerPosition(cid), 2)
		end
	end
	return true
end
