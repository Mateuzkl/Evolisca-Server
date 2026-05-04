local function shuffleTable(t)
    local newTable = {}
    for i = 1, #t do
        randomId = math.random(1, #t)
        table.insert(newTable, t[randomId])
        table.remove(t, randomId)
    end
    return newTable
end 

local function resetPuzzle()
    local availablePillows = {}
    for i = 0, 3 do
        local pillowId = 1686 + i
        for i = 1, 9 do
            table.insert(availablePillows, pillowId)
        end
    end
    availablePillows = shuffleTable(availablePillows)
    local position = {x = 1076, y = 640, z = 7}
    for gx = position.x, position.x + 5 do
        for gy = position.y, position.y + 5 do
            local pillow = math.random(1, #availablePillows)
            local getItem = getThingfromPos({x = gx, y = gy, z = position.z, stackpos = 1})
            doTransformItem(getItem.uid, availablePillows[pillow])
            table.remove(availablePillows, pillow)
        end
    end
    return true
end

local function doResetPillowPuzzle(count)
    if(count == 0) then
        local teleport = getTileItemById({x = 1073, y = 638, z = 7}, 1387)
        if(teleport and teleport.uid and teleport.uid > 0) then
            doRemoveItem(teleport.uid, 1)
        end
        resetPuzzle()
    else
        addEvent(doResetPillowPuzzle, 1000, count - 1)
        doSendAnimatedText({x = 1073, y = 638, z = 7}, count, COLOR_RED)
    end
    return true
end
function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
    local aid = item.actionid
    if(not isPlayer(cid)) then
        return true
    end

    if(aid == 15114) then --pillow puzzle
        doTeleportThing(cid, {x = 1077, y = 632, z = 7})
        doSendMagicEffect({x = 1077, y = 632, z = 7}, CONST_ME_TELEPORT)
        doResetPillowPuzzle(5)
     return true
    end
      return true
    end