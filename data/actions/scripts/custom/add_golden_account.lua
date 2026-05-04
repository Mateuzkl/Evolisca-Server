function onUse(cid, item, fromPosition, itemEx, toPosition)
	local currentGoldenDays = getGoldenAccountLength(cid) / (24 * 60 * 60) -- Convert seconds to days
	if currentGoldenDays >= 330 then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have the maximum of Days Golden Account activated.")
		return true
	end

	local additionalDays = math.min(360 - currentGoldenDays, 30) -- Cap additional days to reach 360
	doSetGoldenAccount(cid, additionalDays)
	doSendMagicEffect(getCreaturePosition(cid), 29)
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You extended your Golden Account by " .. math.floor(additionalDays) .. " days.")
	if currentGoldenDays + additionalDays < 360 then
		doRemoveItem(item.uid, 1)
	end
	return true
end