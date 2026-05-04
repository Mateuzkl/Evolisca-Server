local config = {
    itemIdRequired = 46067,
    checkPositions = {
        {x = 16595, y = 16581, z = 7},
        {x = 16595, y = 16582, z = 7},
        {x = 16595, y = 16583, z = 7},
        {x = 16595, y = 16584, z = 7}
    },
    teleport = {
        position = {x = 16599, y = 16583, z = 7},
        itemId = 1387,
        actionId = 13456,
        removeTime = 60 -- seconds
    }
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    -- Check if all required items are present
    for _, pos in ipairs(config.checkPositions) do
        local tileItem = getTileItemById(pos, config.itemIdRequired)
        if tileItem.uid <= 0 then
            doPlayerSendCancel(cid, "You must place all 4 items in the correct spots.")
            return true
        end
    end

    -- Remove the items from the positions
    for _, pos in ipairs(config.checkPositions) do
        local tileItem = getTileItemById(pos, config.itemIdRequired)
        if tileItem.uid > 0 then
            doRemoveItem(tileItem.uid)
            doSendMagicEffect(pos, CONST_ME_POFF)
        end
    end

    -- Create the teleport
    local tp = doCreateItem(config.teleport.itemId, 1, config.teleport.position)
    if tp then
        doSetItemActionId(tp, config.teleport.actionId)
        doSendMagicEffect(config.teleport.position, CONST_ME_TELEPORT)
        doCreatureSay(cid, "The teleport has been created for 60 seconds!", TALKTYPE_ORANGE_1)

        -- Schedule teleport removal
        addEvent(function(pos, itemId)
            local tileItem = getTileItemById(pos, itemId)
            if tileItem and tileItem.uid > 0 then
                doRemoveItem(tileItem.uid)
                doSendMagicEffect(pos, CONST_ME_POFF)
            end
        end, config.teleport.removeTime * 1000, config.teleport.position, config.teleport.itemId)
    else
        doPlayerSendCancel(cid, "Failed to create the teleport.")
    end

    return true
end
