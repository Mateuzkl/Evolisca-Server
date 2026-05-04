function onDeath(cid, corpse, deathList)
local specs = getSpectators(thingPos(cid), 14, 14)
    for _, pid in ipairs(specs) do
        if(isPlayer(pid)) then
             if getPlayerLevel(pid) > 1000 then
                doPlayerAddLevel(pid, 50)
            elseif getPlayerLevel(pid) >= 1000 and getPlayerLevel(pid) < 2000 then
                doPlayerAddLevel(pid, 30)
            elseif getPlayerLevel(pid) >= 2000 and getPlayerLevel(pid) < 3000 then
                doPlayerAddLevel(pid, 15)
            elseif getPlayerLevel(pid) >= 3000 and getPlayerLevel(pid) < 4000 then
                doPlayerAddLevel(pid, 8)
            elseif getPlayerLevel(pid) >= 4000 then
                doPlayerAddLevel(pid, 3)
            end
            doGratz(cid)
       end
    end
    return true
end
