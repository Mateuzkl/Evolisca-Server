function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.new_island_lvl_300_npc_mission_count)
        if(count == -1) then
            count = 0
        end
        if(name == "infernalist") then -- right creature
        if (getCreatureStorage(cid, PlayerStorageKeys.new_island_lvl_300_npc_mission) == 3) then
            if(count < 700) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.new_island_lvl_300_npc_mission_count, count)
              --  doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." infernalist"..(count == 1 and "" or "s").." out of 700.")
                doPlayerSendChannelMessage(cid, '',"You have killed "..count.." infernalist"..(count == 1 and "" or "s").." out of 700.", TALKTYPE_CHANNEL_O, 13)
                if(count == 700) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.new_island_lvl_300_npc_mission, 4)
                    unregisterCreatureEvent(cid, "infernalist")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Golden Lord.")
                end
            end
        end
    end
end
    return true
end
