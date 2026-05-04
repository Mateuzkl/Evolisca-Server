function onDeath(cid, corpse, deathList)
local specs = getSpectators(thingPos(cid), 38, 38)
    for _, pid in ipairs(specs) do
        if(isPlayer(pid)) then
            doTeleportThing(pid, {x=395, y=1251, z=5}, true)
            doGratz(cid)
    end
    end
    return true
end
