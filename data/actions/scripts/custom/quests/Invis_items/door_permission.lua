function onUse(cid, item, fromPosition, itemEx, toPosition)
	
local door_done = getCreatureStorage(cid, PlayerStorageKeys.invis_quest_door_check)
	if(door_done <= 0) then --do
	doSendMagicEffect(thingPos(item.uid), CONST_ME_MAGICSPHERE)
	doCreatureSetStorage(cid, PlayerStorageKeys.invis_quest_door_check, 1) 				
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Now you have the permission to access the teleport. Good luck.")
else
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have this permission.")
	end

	
	return true
end