function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.mage_outfit_lizard_count)
        if(count == -1) then
            count = 0
        end
        if(name == "lizard chosen") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.mage_outfit_npc_missions) == 3) then
            if(count < 2000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.mage_outfit_lizard_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." Lizard Chosen"..(count == 1 and "" or "s").." out of 2000.")
                doPlayerSendChannelMessage(cid, '',"You have killed "..count.." Lizard Chosen"..(count == 1 and "" or "s").." out of 2000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 2000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.mage_outfit_npc_missions, 4)
                    unregisterCreatureEvent(cid, "mage_lizards_chosen")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Golden Lord.")
                end
            end
            end
        end
    end
    return true
end
