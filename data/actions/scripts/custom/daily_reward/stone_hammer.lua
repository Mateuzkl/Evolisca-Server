function onUse(cid, item, fromPosition, itemEx, toPosition)
    local itemek = itemEx
    if(not itemek) then
        doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
        return false
    end
 local z = thingPos(cid).z
local function getWallBack()    
    local items_creat = doCreateItem(17566, 1, {x = 900, y = 1155, z = z})
    doItemSetAttribute(items_creat, "aid", 15287)
   -- doCreateMonster("shadowgeist", {x = 1922, y = 1353, z = 12}, false, true)
    return true
end
local function SendEffects(cid, pid)
    if((not isPlayer(cid))) then
        return false
    end
    
    local cid_pos = getThingPosition(cid)
    --local effects = {28,29,30,35,40,14,10,3,4}
    local pid_pos = {x = 900, y = 1155, z = z}
    local positions = {{x = cid_pos.x + 1, y = cid_pos.y + 1, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x-1, y = cid_pos.y, z = cid_pos.z}, {x = cid_pos.x + 1, y = cid_pos.y-1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y+1, z = cid_pos.z}, {x = cid_pos.x - 1, y = cid_pos.y - 1, z = cid_pos.z}, {x = cid_pos.x, y = cid_pos.y - 1, z = cid_pos.z}}
    local effects = {75,76,77,78}
    for i = 1, #positions do
        doSendDistanceShoot(positions[i], pid_pos, effects[math.random(1,4)])
    end
end

if(item.itemid == 25337 and itemek.actionid == 15287) then
        doRemoveItem(item.uid, 1)
        local first = getTileItemById({x = 900, y = 1155, z = z}, 17566)
        if(first and first.uid > 0) then
        addEvent(getWallBack, 1000*20)
        SendEffects(cid, pid)
        for x = 1, 20 do
        local n = 20 - x
            addEvent(doSendAnimatedText, x * 1000, {x = 900, y = 1155, z = z}, n > 0 and tostring(n), 180)
        end
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "The stone has been removed!The stone will reappear in 20 seconds..")
        doRemoveItem(first.uid)
        end
    end
        return true
end