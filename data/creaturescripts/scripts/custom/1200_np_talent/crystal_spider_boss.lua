function onKill(cid, target)
    if (isMonster(target) and isPlayer(cid)) then
        local name = string.lower(getCreatureName(target))
        local chance = math.random(1, 100)
        local pos = getCreaturePosition(target)  -- Corrected function name
        if (name == "crystal spider") then -- right creature
            if (getCreatureStorage(cid, PlayerStorageKeys.npc_talent_2000) == 42) then
                if (chance < 3) then
                    doGratz(cid)
                    doCreateMonster("Crystarax", pos, false, true)
                end
            end
        end
    end
    return true
end
