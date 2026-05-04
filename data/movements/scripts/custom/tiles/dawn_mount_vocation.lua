function onStepIn(cid, item, position, fromPosition)
    if isPlayer(cid) then
       if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 then
        doTeleportThing(cid, {x = 1518, y = 877, z = 13}, false)
        doSendMagicEffect(getPlayerPosition(cid), 10)
    else
        doTeleportThing(cid, {x = 1518, y = 877, z = 12}, false)
        doSendMagicEffect(getPlayerPosition(cid), 10)
    end
end
    return true
end 