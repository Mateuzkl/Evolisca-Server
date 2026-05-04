function onKill(cid, target)
	if not isPlayer(cid) then
		return true
	end
	if not isMonster(target) then
		return true
	end
    local name = string.lower(getCreatureName(target))
	if name ~= "dreadlord azazel" then
		return true
	end
	if not (getCreatureStorage(cid, PlayerStorageKeys.demon_outfit_missions_check) == 3) then
		return true
	end
        local count = getCreatureStorage(cid, PlayerStorageKeys.demon_outfit_missions_count)
        if(count == -1) then
            count = 0
        end
            if(count < 5) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.demon_outfit_missions_count, count)
              --  doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." dreadlord azazel"..(count == 1 and "" or "s").." out of 5.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." dreadlord azazel"..(count == 1 and "" or "s").." out of 5.", TALKTYPE_CHANNEL_O, 13)
                if(count == 5) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.demon_outfit_missions_check, 4)
                    unregisterCreatureEvent(cid, "dreadlord_azazel_boss")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Seth.")
                end
            end
    return true
end
