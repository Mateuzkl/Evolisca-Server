function onKill(cid, target)
	if not isPlayer(cid) then
		return true
	end
	if not isMonster(target) then
		return true
	end
    local name = string.lower(getCreatureName(target))
	if name ~= "rahemos" then
		return true
	end
	if not (getCreatureStorage(cid, PlayerStorageKeys.new_legendary_warrior_missions) == 3) then
		return true
	end 
        local count = getCreatureStorage(cid, PlayerStorageKeys.new_legendary_warrior_count)
        if(count == -1) then
            count = 0
        end
            if(count < 3000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.new_legendary_warrior_count, count)
               -- doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." Rahemos"..(count == 1 and "" or "s").." out of 3000.")
                doPlayerSendChannelMessage(cid, '',"You have killed "..count.." Rahemos"..(count == 1 and "" or "s").." out of 3000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 3000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.new_legendary_warrior_missions, 4)
                    unregisterCreatureEvent(cid, "rahemos_mission")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Seth.")
                end
            end
    return true
end
