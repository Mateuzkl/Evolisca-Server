function onKill(cid, target)
	if not isPlayer(cid) then
		return true
	end
	if not isMonster(target) then
		return true
	end
    local name = string.lower(getCreatureName(target))
	if name ~= "frazzlemaw" then
		return true
	end
	if not (getCreatureStorage(cid, PlayerStorageKeys.Winter_Warden_mission) == 3) then
		return true
	end
    local count = getCreatureStorage(cid, PlayerStorageKeys.Winter_Warden_count)
    if(count == -1) then
        count = 0
    end
	if(count < 10000) then
		count = count + 1
		doCreatureSetStorage(cid, PlayerStorageKeys.Winter_Warden_count, count)
		--doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." frazzlemaw"..(count == 1 and "" or "s").." out of 10000.")
		doPlayerSendChannelMessage(cid, '',"You have killed "..count.." frazzlemaw"..(count == 1 and "" or "s").." out of 10000.", TALKTYPE_CHANNEL_O, 13)
		if(count == 10000) then --finished
			doGratz(cid)
			doCreatureSetStorage(cid, PlayerStorageKeys.Winter_Warden_mission, 4)
			unregisterCreatureEvent(cid, "frazzlemaw_mission")
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Abo Talb.")
		end
	end
    return true
end
