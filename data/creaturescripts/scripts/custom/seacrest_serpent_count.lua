function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.pumpkin_mummy_task_kill_count)
        if(count == -1) then
            count = 0
        end
        if(name == "seacrest serpent") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.pumpkin_mummy_mission) == 3) then
            if(count < 30000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.pumpkin_mummy_task_kill_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." Seacrest Serpent"..(count == 1 and "" or "s").." out of 30000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 30000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.pumpkin_mummy_mission, 4)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your Seacrest Serpent task go back to Sesmo.")
                end
            end
        end
    end
end
    return true
end
