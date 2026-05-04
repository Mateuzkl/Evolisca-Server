function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.nexweaver_missions_count)
        if(count == -1) then
            count = 0
        end
        if(name == "little devil") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.nexweaver_missions) == 3) then
            if(count < 20000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.nexweaver_missions_count, count)
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." little devil"..(count == 1 and "" or "s").." out of 20000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 20000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.nexweaver_missions, 4)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your little devil task.")
                end
            end
        end
    end
end
    return true
end
