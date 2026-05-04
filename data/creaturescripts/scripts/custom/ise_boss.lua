function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        if(name == "ise") then -- right creature
        if (getCreatureStorage(cid, PlayerStorageKeys.ghost_blade_missions_check) == 3) then
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.ghost_blade_missions_check, 4)
                    unregisterCreatureEvent(cid, "ise_boss")
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed the ise go back and tell Zin.")
        end
    end
end
    return true
end
