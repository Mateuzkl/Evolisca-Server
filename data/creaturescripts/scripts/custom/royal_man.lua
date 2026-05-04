function onKill(cid, target)
	if not isPlayer(cid) then
		return true
	end
	if not isMonster(target) then
		return true
	end
    local name = string.lower(getCreatureName(target))
	if name ~= "royal man" then
		return true
	end
	if not (getCreatureStorage(cid, PlayerStorageKeys.royal_man_outfit_mission) == 1) then
		return true
	end 
        local count = getCreatureStorage(cid, PlayerStorageKeys.royal_man_kill_count)
        if(count == -1) then
            count = 0
        end
            if(count < 3000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.royal_man_kill_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." Royal Man"..(count == 1 and "" or "s").." out of 3000.")
                doPlayerSendChannelMessage(cid, '',"You have killed "..count.." Royal Man"..(count == 1 and "" or "s").." out of 3000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 3000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.royal_man_outfit_mission, 2)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Golden Lord.")
                end
            end
    return true
end
