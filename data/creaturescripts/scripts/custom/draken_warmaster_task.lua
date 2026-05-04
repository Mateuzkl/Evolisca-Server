function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local count = getCreatureStorage(cid, PlayerStorageKeys.end_game_weapon_kill_count)
        if(count == -1) then
            count = 0
        end
        if(name == "draken warmaster") then -- right creature
        if (getCreatureStorage(cid, PlayerStorageKeys.end_game_weapon_npc) == 1) then
            if(count < 25000) then
                count = count + 1
                doCreatureSetStorage(cid, PlayerStorageKeys.end_game_weapon_kill_count, count)
                --doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." draken warmaster"..(count == 1 and "" or "s").." out of 25000.")
                doPlayerSendChannelMessage(cid, '', "You have killed "..count.." draken warmaster"..(count == 1 and "" or "s").." out of 25000.", TALKTYPE_CHANNEL_O, 13)
                if(count == 25000) then --finished
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.end_game_weapon_npc, 2)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to Sozan.")
                end
            end
        end
    end
end
    return true
end
