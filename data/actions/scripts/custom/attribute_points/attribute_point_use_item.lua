local config = {
	-- old iron
	[37458] = {	-- from random box
		storage = PlayerStorageKeys.attribute_point_use_item_1,
		how_many_tame_use = 5
	},
	-- mystic root
	[25379] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_from_dung_token,
		how_many_tame_use = 100
	},
	[44476] = {	-- item UID
		storage = PlayerStorageKeys.attribute_point_from_events,
		how_many_tame_use = 10
	}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
		local item_id = config[item.id]
		if item_id then
			if getPlayerStorageValue(cid, item_id.storage) < item_id.how_many_tame_use then
				addAttributePoint(cid)
				doSendMagicEffect(getPlayerPosition(cid), 72)
				setPlayerStorageValue(cid, item_id.storage, getPlayerStorageValue(cid, item_id.storage)+1)
				doRemoveItem(item.uid, 1)
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already got "..item_id.how_many_tame_use.." points from these items.")
				doSendMagicEffect(getThingPos(cid), 2)
			end
		end
	end
	return true
end
