function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.ice_city_chakoya_tribewarden_count)
        if(count == -1) then
            count = 0
        end
        if(name == "chakoya tribewarden") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.ice_city_travel_npc) == 3) then
            if(count < 15000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.ice_city_chakoya_tribewarden_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." Chakoya Tribewarden"..(count == 1 and "" or "s").." out of 15000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 15000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.ice_city_travel_npc_done, 1)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your Chakoya Tribewarden task list.")
                end
            end
        end
    end
end
    return true
end
