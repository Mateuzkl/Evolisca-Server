function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
if(item.actionid == 16480) then --teleport TO magic gems anvil
        local inside = getTopCreature({x = 1006, y = 996, z = 5})
        if(inside and inside.uid > 0) then
            local idle = getPlayerIdleTime(inside.uid)
            if(idle > 1000 * 120) then -- he is idle, kick him out.
                doTeleportThing(inside.uid, fromPosition, true)
                doTeleportThing(cid, {x = 1006, y = 996, z = 4})
                doSendMagicEffect({x = 1006, y = 996, z = 5}, CONST_ME_TELEPORT)
                doSendDistanceShoot(fromPosition, {x = 1006, y = 996, z = 5}, CONST_ANI_ENERGY)
            else
                doTeleportThing(cid, fromPosition, true)
                return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, but someone is inside already.")
            end
        end     
        doTeleportThing(cid, {x = 1006, y = 996, z = 5})
        doSendMagicEffect({x = 1006, y = 996, z = 5}, CONST_ME_TELEPORT)
        if(fromPosition.x ~= 0) then
            doSendDistanceShoot(fromPosition, {x = 1006, y = 996, z = 5}, CONST_ANI_ENERGY)
        end
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Welcome to Magic transform room. Read the blackboard for more info.")
    elseif(item.actionid == 16481) then --teleport FROM magic gems anvil
        local function doGiveGemsBack(cid)          
            local rightPos = {x = 1007, y = 995, z = 5, stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE}
            local right = getThingFromPos(rightPos, false)          
            if(right and right.uid and isInArray({41460, 41461, 41462, 41463, 41464, 2157, 40407}, right.itemid)) then
                doPlayerAddItem(cid, right.itemid, right.type, true)
                doRemoveItem(right.uid)
                return doGiveGemsBack(cid)
            elseif(right and right.uid and isAbilityStone(right.itemid)) then
                doPlayerAddItem(cid, right.itemid, right.type, true)
                doRemoveItem(right.uid)
                return doGiveGemsBack(cid)
            end
            
            local leftPos = {x = 1005, y = 995, z = 5, stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE}
            local left = getThingFromPos(leftPos, false)
            if(left and left and isInArray({41460, 41461, 41462, 41463, 41464, 2157, 40407}, left.itemid)) then
                doPlayerAddItem(cid, left.itemid, left.type, true)
                doRemoveItem(left.uid)
                return doGiveGemsBack(cid)
            elseif(left and left.uid and isAbilityStone(left.itemid)) then
                doPlayerAddItem(cid, left.itemid, left.type, true)
                doRemoveItem(left.uid)
                return doGiveGemsBack(cid)
            end
            return true
        end
        local tp_pos = thingPos(item.uid)       
        doTeleportThing(cid, {x = tp_pos.x, y = 1000, z = 5})
        doGiveGemsBack(cid)
        doSendMagicEffect({x = tp_pos.x, y = 1000, z = 5}, CONST_ME_TELEPORT)
        if(fromPosition.x ~= 0) then
            doSendDistanceShoot(fromPosition, {x = tp_pos.x, y = 1000, z = 5}, CONST_ANI_ENERGY)
        end
    end
          return true
        end