function onStepIn(cid, item, position, fromPosition)
     local players_inside = false
    local monsters_inside = {}
    local specs = getSpectators({x = 1008, y = 1004, z = 5}, 1, 1, false)
    if(specs ~= nil) then
        for _, pid in ipairs(specs) do
            if(isPlayer(pid)) then
                players_inside = true
                break
            end
        end
    end

    if(players_inside) then
        doPlayerSendTextMessage(cid, 22, "Sorry, but someone is already here. You must wait till he will finish.")
         doTeleportThing(cid, fromPosition, true)
        return false
    end

 local tp_pos = thingPos(item.uid)
if(fromPosition.x ~= 0) then
            doSendDistanceShoot(fromPosition, {x = 1008, y = 1004, z = 5}, CONST_ANI_ENERGY)
        end

    doTeleportThing(cid, {x = 1008, y = 1004, z = 5}) -- where npc

        return true  
end 