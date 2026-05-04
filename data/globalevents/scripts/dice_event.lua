local function RemoveTPDice(count, pos)
    if count == 0 then
        local tp = getTileItemById(pos, 1387)
        if tp.uid > 0 then
            doRemoveItem(tp.uid, 1)
            doSendMagicEffect(pos, CONST_ME_POFF)
        end
    else
        if count > 10 then
            doSendAnimatedText(pos, tostring(count), COLOR_LIGHTGREEN)
        else
            doSendAnimatedText(pos, tostring(count), COLOR_DARKRED)
        end

        if count == 10 then
            doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
            doSendMagicEffect(pos, CONST_ME_TUTORIALSQUARE)
        end

        addEvent(RemoveTPDice, 1000, count - 1, pos)
    end
end

local function doStartEventDice(cid, count)
    if(count == 0) then
        local first = getTileItemById({x = 1013, y = 1038, z = 14}, 1354)
        if(first and first.uid > 0) then
            doRemoveItem(first.uid)
            addEvent(doCreateItem,1000 * 60, 1354, 1, {x = 1013, y = 1038, z = 14})
            doSendMagicEffect({x = 1013, y = 1038, z = 14}, CONST_ME_POFF)
        end
        doBroadcastMessage("Dice Event has started! Good luck to all players participating.", MESSAGE_STATUS_WARNING)
    else
            local state = getStorage(GlobalStorageKeys.dic_event_item_id)
        doBroadcastMessage("Dice event will be started in "..count.." minute"..(count == 1 and "" or "s")..", reward "..getItemInfo(state).name..".", MESSAGE_STATUS_WARNING)
        addEvent(doStartEventDice, 1000 * 60, cid, count - 1)
    end
end
function onTime()
   addEvent(doStartEventDice, 1000 * 60, cid, 2)

local rewardPos = {x = 1007, y = 1035, z = 13}
local teleport = doCreateItem(1387, 1, {x = 1005, y = 995, z = 7})
doItemSetAttribute(teleport, "aid", 13421)

local rewardItems = {41282, 41306, 46228, 41198, 41199, 46227, 45916, 25172, 41519}

local tileItems = getTileInfo(rewardPos)
if tileItems then
    for _, itemId in ipairs(rewardItems) do
        local item = getTileItemById(rewardPos, itemId)
        while item and item.uid > 0 do
            doRemoveItem(item.uid)
            item = getTileItemById(rewardPos, itemId)
        end
    end
end
local random_item = rewardItems[math.random(1, #rewardItems)]
doCreateItem(random_item, 1, rewardPos)
doSetStorage(GlobalStorageKeys.dic_event_item_id, random_item)

doBroadcastMessage("Dice event will be started in 3 minutes, reward " .. getItemInfo(random_item).name .. "!", MESSAGE_STATUS_WARNING)

addEvent(RemoveTPDice, 1000, 180, {x = 1005, y = 995, z = 7})
        return true
end 
