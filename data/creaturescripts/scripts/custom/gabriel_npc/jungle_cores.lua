function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.gabriel_jungle_core_count)
        if(count == -1) then
            count = 0
        end
        if(name == "jungle core") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.gabriel_mission) == 6) then
            if(count < 10) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.gabriel_jungle_core_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." Jungle Core"..(count == 1 and "" or "s").." out of 10.", TALKTYPE_CHANNEL_O, 13)
                if(count == 10) then --finished
                    doGratz(cid)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your Jungle Core task list.")
                end
            end
        end
    end
end
    return true
end
