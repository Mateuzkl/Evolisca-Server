function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.shadowlotus_disciple_task_kill_count)
        if(count == -1) then
            count = 0
        end
        if(name == "barbarian bloodwalker" or name == "barbarian headsplitter" or name == "barbarian brutetamer") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.shadowlotus_disciple_mission) == 3) then
            if(count < 60000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.shadowlotus_disciple_task_kill_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." Barbarian"..(count == 1 and "" or "s").." out of 60000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 60000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.shadowlotus_disciple_mission, 4)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your Barbarian task go back to Tailor.")
                end
            end
        end
    end
end
    return true
end
