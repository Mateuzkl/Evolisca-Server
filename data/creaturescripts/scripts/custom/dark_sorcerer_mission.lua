function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.demon_outfit_dark_sorcerer_count)
        if(count == -1) then
            count = 0
        end
        if(name == "dark sorcerer") then -- right creature
        if (getCreatureStorage(cid, PlayerStorageKeys.demon_outfit_missions_check) == 6) then
            if(count < 3000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.demon_outfit_dark_sorcerer_count, count)
             --   doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." dark sorcerer"..(count == 1 and "" or "s").." out of 3000.")
                doPlayerSendChannelMessage(cid, '',  "You have killed "..count.." dark sorcerer"..(count == 1 and "" or "s").." out of 3000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 3000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.demon_outfit_dark_sorcerer_check, 1)
                    unregisterCreatureEvent(cid, "dark_sorcerer_mission")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Seth.")
                end
            end
        end
    end
end
    return true
end
