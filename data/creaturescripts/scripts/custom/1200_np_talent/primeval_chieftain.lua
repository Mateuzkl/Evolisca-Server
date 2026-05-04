function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.four_npc_talent_2000_mission_count)
        if(count == -1) then
            count = 0
        end
        if(name == "primeval chieftain") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.npc_talent_2000) == 12) then
            if(count < 15) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.four_npc_talent_2000_mission_count, count)
               -- doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." primeval chieftain"..(count == 1 and "" or "s").." out of 15.")
                doPlayerSendChannelMessage(cid, '',  "You have killed "..count.." primeval chieftain"..(count == 1 and "" or "s").." out of 15.", TALKTYPE_CHANNEL_O, 13)
                if(count == 15) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.primeval_chieftain_2000_mission, 1)
                    unregisterCreatureEvent(cid, "primeval_chieftain_2k_talent")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Orion.")
                end
            end
        end
    end
end
    return true
end
