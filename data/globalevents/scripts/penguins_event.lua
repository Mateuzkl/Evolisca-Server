local function doStartPenguinsEvent(count)
    if(count == 0) then
        doCreateMonster("penguin summoner", {x=1150, y=948, z=7})
        doBroadcastMessage("Penguins event has been started, Kill the Penguin Summoner.", MESSAGE_STATUS_WARNING)
    else
        doBroadcastMessage("Penguins event will be started in "..count.." minute"..(count == 1 and "" or "s")..", prepare to defend temple of Evolisca City!", MESSAGE_STATUS_WARNING)
        addEvent(doStartPenguinsEvent, 1000 * 60, count - 1)
    end
end

local function RemoveTP(count, pos)
    if(count == 0) then
        if(getTileItemById(pos, 1387).uid > 0) then
            doRemoveItem(getTileItemById(pos, 1387).uid, 1)
            doSendMagicEffect(pos, CONST_ME_POFF)
        end
    else
        if(count > 10) then
            doSendAnimatedText(pos, tostring(count), COLOR_LIGHTGREEN)
        else
            doSendAnimatedText(pos, tostring(count), COLOR_DARKRED)
        end
        
        if (count == 10) then
            doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
            doSendMagicEffect(pos, CONST_ME_TUTORIALSQUARE)
        end
        addEvent(RemoveTP, 1000, count-1, pos)
    end
end

function onTime()
    doBroadcastMessage("Penguins event will be started in 3 minutes, prepare to defend temple of Our City!", MESSAGE_STATUS_WARNING)
        addEvent(doStartPenguinsEvent, 1000 * 60, 2)
        doCreateTeleport(1387, {x=1135, y=948, z=7}, {x=1005, y=995, z=7})
        addEvent(RemoveTP, 1000, 300, {x=1005, y=995, z=7})
end 
