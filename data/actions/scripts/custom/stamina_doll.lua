function onUse(cid, item, fromPosition, itemEx, toPosition)
	local stamina_full = 42 * 60	-- 42 hours
	if (getPlayerStamina(cid) >= stamina_full) then
		doPlayerSendCancel(cid, "Your stamina is already green and you still enjoy the bouns.")
	else
		doPlayerSetStamina(cid, stamina_full)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Your stamina has been refilled.")
		doSendMagicEffect(getPlayerPosition(cid), CONST_ME_199)
		doRemoveItem(item.uid)
	end
	return true
end
