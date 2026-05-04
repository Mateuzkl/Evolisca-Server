function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.war_golem_task_count)
        if(count == -1) then
            count = 0
        end
        if(name == "war golem") then -- right creature
        if (getCreatureStorage(cid, PlayerStorageKeys.war_golem_task_check) == 1) then
            if(count < 15000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.war_golem_task_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." war golem"..(count == 1 and "" or "s").." out of 15000.")
                doPlayerSendChannelMessage(cid, '',"You have killed "..count.." war golem"..(count == 1 and "" or "s").." out of 15000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 15000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.war_golem_task_check, 2)
                    unregisterCreatureEvent(cid, "war_golem_mission")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Um Samy.")
                end
            end
        end
    end
end
    return true
end
