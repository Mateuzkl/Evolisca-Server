function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.organic_matter_count)
        if(count == -1) then
            count = 0
        end
        if(name == "organic matter") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.easter_bunny_npc_missions) == 3) then
            if(count < 25000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.organic_matter_count, count)
                 doPlayerSendChannelMessage(cid, '', "You have killed "..count.." organic matter"..(count == 1 and "" or "s").." out of 25000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 25000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.easter_bunny_npc_missions, 4)
                    unregisterCreatureEvent(cid, "organic_matter")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You’ve finished killing 25,000 Organic Matter. Now return to Sevnr and see what’s next.")
                end
            end
        end
    end
end
    return true
end
