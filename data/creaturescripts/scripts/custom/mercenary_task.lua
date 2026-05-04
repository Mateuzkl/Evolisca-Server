function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.mercenary_abdo_npc_mission_count)
        if(count == -1) then
            count = 0
        end
        if(name == "mercenary") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.abdo_abdo_npc_mission) == 3) then
            if(count < 3000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.mercenary_abdo_npc_mission_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." Mercenary"..(count == 1 and "" or "s").." out of 3000.")
                doPlayerSendChannelMessage(cid, '',"You have killed "..count.." Mercenary"..(count == 1 and "" or "s").." out of 3000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 3000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.abdo_abdo_npc_mission, 4)
                    unregisterCreatureEvent(cid, "mercenarys")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Zithrox.")
                end
            end
        end
    end
end
    return true
end
