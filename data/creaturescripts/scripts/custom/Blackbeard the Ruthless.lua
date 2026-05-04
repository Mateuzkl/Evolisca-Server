function onKill(cid, target)
	if not isPlayer(cid) then
		return true
	end
	if not isMonster(target) then
		return true
	end
    local name = string.lower(getCreatureName(target))
	if name ~= "blackbeard the ruthless" then
		return true
	end
	if not (getCreatureStorage(cid, PlayerStorageKeys.roshamuul_island_mission) == 1) then
		return true
	end 
        local count = getCreatureStorage(cid, PlayerStorageKeys.roshamuul_island_count)
        if(count == -1) then
            count = 0
        end
            if(count < 10) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.roshamuul_island_count, count)
               -- doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." blackbeard the ruthless"..(count == 1 and "" or "s").." out of 10.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." blackbeard the ruthless"..(count == 1 and "" or "s").." out of 10.", TALKTYPE_CHANNEL_O, 13)
                if(count == 10) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.roshamuul_island_mission, 2)
                    unregisterCreatureEvent(cid, "blackbeard_the_ruthless")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Desoky.")
                end
            end
    return true
end
