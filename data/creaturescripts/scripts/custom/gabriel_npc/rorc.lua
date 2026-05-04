function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.gabriel_rorc_count)
        if(count == -1) then
            count = 0
        end
        if(name == "rorc") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.gabriel_mission) == 1) then
            if(count < 8000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.gabriel_rorc_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." Rorc"..(count == 1 and "" or "s").." out of 8000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 8000) then --finished
                doCreatureSetStorage(cid, PlayerStorageKeys.gabriel_mission, 2)
                    doGratz(cid)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your Rorc task list.")
                end
            end
        end
    end
end
    return true
end
