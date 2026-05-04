function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.nightstinger_mount_count)
        if(count == -1) then
            count = 0
        end
        if(name == "guzzlemaw") then -- right creature
        if (getCreatureStorage(cid, PlayerStorageKeys.nightstinger_mount_check) == 1) then
            if(count < 10000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.nightstinger_mount_count, count)
               -- doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." guzzlemaw"..(count == 1 and "" or "s").." out of 10000.")
                doPlayerSendChannelMessage(cid, '',"You have killed "..count.." guzzlemaw"..(count == 1 and "" or "s").." out of 10000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 10000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.nightstinger_mount_check, 2)
                    unregisterCreatureEvent(cid, "nightstinger_mount_mission")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Seamon.")
                end
            end
        end
    end
end
    return true
end
