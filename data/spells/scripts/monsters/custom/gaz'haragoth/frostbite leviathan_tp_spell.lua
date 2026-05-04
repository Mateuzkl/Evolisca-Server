function onCastSpell(cid, var)
    local rand = math.random(1,3)
    local position = getCreaturePosition(cid)
    if(rand == 1) then --tp all to me   
        local spectators = getSpectators(position, 17, 17, 0) 
        if(spectators ~= nil) then
            for _, pid in ipairs(spectators) do
                if(isPlayer(pid) and (math.random(1,2) == 1)) then
                    local where = getClosestFreeTile(cid, position, true, true)
                    doSendDistanceShoot(thingPos(pid), where, CONST_ANI_ENERGY)
                    doTeleportThing(pid, where)
                    doSendDistanceShoot(thingPos(pid), where, CONST_ANI_ENERGY)
                end
            end
        end
    end
    return true 
end
