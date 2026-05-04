function onUse(cid, item, fromPosition, itemEx, toPosition)
   if getPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check) >= 5 then
   	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "empty.")	
   	return true
   end

	if isPlayer(cid) then
if getPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check) == 4 then
	setPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_check, 5)
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Saga outfit.")	
	addAttributePoint(cid)
	doGratz(cid)
	setPlayerStorageValue(cid, PlayerStorageKeys.saga_outfit_unlock, 1)
else
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean four rooms and obtain access from the statue.")	
	end
end
	return true
end
