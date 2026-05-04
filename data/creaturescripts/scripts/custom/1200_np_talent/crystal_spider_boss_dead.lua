function onKill(cid, target)
    if(isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))  
        local chance = math.random(1,100)
        local pos = getCreaturePosition(target)
        if(name == "crystarax") then -- right creature
        if(getCreatureStorage(cid, PlayerStorageKeys.npc_talent_2000) == 42) then
                    doGratz(cid)
                    doCreatureSetStorage(cid, PlayerStorageKeys.npc_talent_2000, 43)
                     doCreatureSetStorage(cid, PlayerStorageKeys.crystarax_boss, 1)
    end
    end
end
    return true
end
