function onUse(cid, item, fromPosition, itemEx, toPosition)
	if isPlayer(cid) then
			if getPlayerStorageValue(cid, PlayerStorageKeys.ring_600_jungle_acce) < 1 then
				setPlayerStorageValue(cid,  PlayerStorageKeys.ring_600_jungle_acce, 1)
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Now you have access to enter the final room.")
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_PURPLESD)
				doRemoveItem(item.uid)
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already used this jungle before.")
				doSendMagicEffect(getThingPos(cid), 2)
			end
		end
	return true
end
