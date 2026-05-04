local function pushBack(cid, position, fromPosition, displayMessage)
	doTeleportThing(cid, fromPosition, false)
	if(displayMessage) then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "There no active teleport right now.")
	end
end

function onStepIn(cid, item, position, fromPosition)
	if(not isPlayer(cid)) then
		return true
	end
	local pos = {x = 1811, y = 408, z = 15}
	local check = getTileItemById(pos, 1387).uid
	local warloc_pos = {x = 852, y = 213, z = 15}
	local warlock_check = getTileItemById(warloc_pos, 1387).uid
	if check >= 1 then 
		return true
	elseif warlock_check >= 1 then
		return true
	else
pushBack(cid, position, fromPosition, true)
	return true
end
return true
end