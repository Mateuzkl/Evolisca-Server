function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.demon_skeleton_count)
        if(count == -1) then
            count = 0
        end
        if(name == "bog raider") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.demon_skeleton_missions) == 3) then
            if(count < 300) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.demon_skeleton_count, count)
              --  doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." bog raider"..(count == 1 and "" or "s").." out of 300.")
                 doPlayerSendChannelMessage(cid, '', "You have killed "..count.." bog raider"..(count == 1 and "" or "s").." out of 300.", TALKTYPE_CHANNEL_O, 13)
                if(count == 300) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.demon_skeleton_missions, 4)
                    unregisterCreatureEvent(cid, "bog_raider")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Orion.")
                end
            end
        end
    end
end
    return true
end
