local ITEM_ID = 9486
local POSITIONS = {
    {x = 2090, y = 2442, z = 4},
    {x = 2091, y = 2442, z = 4},
    {x = 2092, y = 2442, z = 4}
}
local RESPAWN_DELAY = 60 * 1000 -- 60 seconds

-- Respawn function
local function respawnItemse()
    for _, pos in ipairs(POSITIONS) do
        local tile = getTileItemById(pos, ITEM_ID)
        if not tile or tile.uid == 0 then
            doCreateItem(ITEM_ID, 1, pos)
            doSendMagicEffect(pos, CONST_ME_TELEPORT)
        end
    end
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    for _, pos in ipairs(POSITIONS) do
        local target = getTileItemById(pos, ITEM_ID)
        if target and target.uid > 0 then
            doRemoveItem(target.uid)
            doSendMagicEffect(pos, CONST_ME_POFF)
        end
    end

    addEvent(respawnItemse, RESPAWN_DELAY)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "The objects will return in 60 seconds.")
    return true
end