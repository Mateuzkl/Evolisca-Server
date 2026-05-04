function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.xhioylong_shenlong_count)
        if(count == -1) then
            count = 0
        end
        if(name == "shenlong") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.xhioylong_mission) == 1) then
            if(count < 5000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.xhioylong_shenlong_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." shenlong"..(count == 1 and "" or "s").." out of 5000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 5000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.xhioylong_mission, 2)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your shenlong task list.")
                end
            end
        end
    end
end
    return true
end
