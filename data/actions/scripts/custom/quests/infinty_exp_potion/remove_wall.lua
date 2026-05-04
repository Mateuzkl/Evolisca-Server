local ITEM_ID = 3766
local POSITIONS = {
    {x = 2165, y = 2532, z = 6},
    {x = 2165, y = 2533, z = 6}
}
local RESPAWN_DELAY = 60 * 1000 -- 60 seconds

-- Respawn function
local function respawnItems()
    for _, pos in ipairs(POSITIONS) do
        local tile = getTileItemById(pos, ITEM_ID)
        if not tile or tile.uid == 0 then
            doCreateItem(ITEM_ID, 1, pos)
            doSendMagicEffect(pos, CONST_ME_TELEPORT)
        end
    end
end

-- Main trigger function (can be called by action, lever, movement, etc.)
function onUse(cid, item, fromPosition, itemEx, toPosition)
    for _, pos in ipairs(POSITIONS) do
        local target = getTileItemById(pos, ITEM_ID)
        if target and target.uid > 0 then
            doRemoveItem(target.uid)
            doSendMagicEffect(pos, CONST_ME_POFF)
        end
    end

    addEvent(respawnItems, RESPAWN_DELAY)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "The objects will return in 60 seconds.")
    return true
end