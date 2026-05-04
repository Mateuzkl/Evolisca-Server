function onUse(cid, item, fromPosition, itemEx, toPosition)
	if not isPlayer(cid) or not itemEx or itemEx.uid <= 0 then
		return false
	end

	local recover_exp = getItemAttribute(itemEx.uid, "restoreexp")
	if recover_exp and recover_exp > 0 then
		doPlayerAddExp(cid, recover_exp)
		doRemoveItem(item.uid, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,
			"Congratulations! You have recovered " .. recover_exp .. " experience lost in your last death.")
	else
		doPlayerSendCancel(cid, "This item cannot be used to recover experience.")
	end
	return true
end
