function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
    local aid = item.actionid
    if(not isPlayer(cid)) then
        return true
    end
    if(aid == 13430) then --teleport to pvp arena
        local enters = {{x = 16803, y = 16964, z = 7}, {x = 16821, y = 16910, z = 7}}
        doTeleportThing(cid, enters[math.random(1,2)])
        local players = getPlayersOnline()
        local count = 0
        local names = ""
        if(players ~= nil and #players > 0) then
            for _, pid in ipairs(players) do
                if(isPlayer(pid) and getCreatureStorage(pid, 679132) > 0) then
                    count = count + 1
                    if(names == "") then
                        names = getCreatureName(pid)
                    else
                        names = ""..names..", "..getCreatureName(pid)..""
                    end
                end
            end
        end
        if(count == 0) then
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Welcome to PvP Arena. You are alone here right now. Call your friends or enemies to join!")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Welcome to PvP Arena. There are "..count.." player"..(count == 1 and "" or "s").." inside("..names..").")
        end
        doCreatureSetStorage(cid, 679132, 1)
    elseif(aid == 13431) then --tp from pvp arena
        doCreatureSetStorage(cid, 679132, 0)     
        doTeleportThing(cid, {x = 1000, y = 1000, z = 7})
    end
        return true
    end