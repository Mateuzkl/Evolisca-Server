function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.spiky_carnivor_talent_2000_mission_count)
        if(count == -1) then
            count = 0
        end
        if(name == "spiky carnivor") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.npc_talent_2000) == 29) then
            if(count < 60000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.spiky_carnivor_talent_2000_mission_count, count)
              --  doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." Spiky Carnivor"..(count == 1 and "" or "s").." out of 60000.")
                doPlayerSendChannelMessage(cid, '',  "You have killed "..count.." Spiky Carnivor"..(count == 1 and "" or "s").." out of 60000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 60000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.npc_talent_2000, 30)
                    unregisterCreatureEvent(cid, "spiky_carnivor")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Abu Obaida.")
                end
            end
        end
    end
end
    return true
end
