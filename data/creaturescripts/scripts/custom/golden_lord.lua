function onKill(cid, target)
	if not isPlayer(cid) then
		return true
	end
	if not isMonster(target) then
		return true
	end
    local name = string.lower(getCreatureName(target))
	if name ~= "golden lord" then
		return true
	end
	if not (getCreatureStorage(cid, PlayerStorageKeys.talent_npc_missions) == 3) then
		return true
	end 
        local count = getCreatureStorage(cid, PlayerStorageKeys.golden_lord_count)
        if(count == -1) then
            count = 0
        end
			if(count < 1000) then
				count = count + 1
				doCreatureSetStorage(cid, PlayerStorageKeys.golden_lord_count, count)
				--doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." golden lord"..(count == 1 and "" or "s").." out of 1000.")
				doPlayerSendChannelMessage(cid, '',"You have killed "..count.." golden lord"..(count == 1 and "" or "s").." out of 1000.", TALKTYPE_CHANNEL_O, 13)
				if(count == 1000) then --finished
					doGratz(cid)
					doCreatureSetStorage(cid, PlayerStorageKeys.talent_npc_missions, 4)
					unregisterCreatureEvent(cid, "golden_lord")
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Golden Lord.")
				end
			end
	return true
end
