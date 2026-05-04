function onStepIn(cid, item, position, fromPosition)
    local tp_pos = thingPos(item.uid)
if(fromPosition.x ~= 0) then
            doSendDistanceShoot(fromPosition, {x = 1006, y = 1004, z = 5}, CONST_ANI_ENERGY)
        end

    doTeleportThing(cid, {x = 1006, y = 1004, z = 5}) -- where npc

        return true  
end 