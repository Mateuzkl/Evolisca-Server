local items_to_change = {37606}
local crafting_items = {
    { source_items = {41460, 41461, 41462, 41463, 41464, 22424}, crafted_item = 37606, crafted_count = 1},
    { source_items = {41389, 41390, 41391, 41392, 41393, 41400}, crafted_item = 41643, crafted_count = 1},
}

function getTileItemByIds(pos, ids)
    for _, id in ipairs(ids) do
        local item = getTileItemById(pos, id)
        if item.itemid ~= 0 then
            return item
        end
    end
    return {itemid = 0}
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local buff_pos = {x=1005, y=995, z=5, stackpos = STACKPOS_TOP_MOVEABLE_ITEM_OR_CREATURE}
    local other_item = getThingFromPos(buff_pos, false)
    local found = false

    for _, craft in ipairs(crafting_items) do
        local buffary_coins = getTileItemByIds(buff_pos, craft.source_items)

        if buffary_coins.itemid ~= 0 then
            local count = 1
            local old_pos = getThingPosition(buffary_coins.uid)
            doSendMagicEffect(old_pos, CONST_ME_MAGIC_RED)
            doRemoveItem(buffary_coins.uid, count)
            local need_to_give = craft.crafted_count
            local create_pos = {x=1007, y=995, z=5}
            if need_to_give >= 1 then
                doCreateItem(craft.crafted_item, need_to_give, create_pos)
                doSendMagicEffect(create_pos, CONST_ME_TELEPORT)
                doSendDistanceShoot(old_pos, create_pos, CONST_ANI_ENERGY)
            end
            found = true
            break
        end
    end

    if not found then
        if other_item == nil or (not isInArray(items_to_change, other_item.itemid)) then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Place the required items in the left-hand.")
            doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
            return false
        end

        if isInArray(items_to_change, other_item.itemid) then
            local count = 7
            doCreateItem(ITEM_BUFFARY_COIN, count, {x=1005, y=995, z=5})
            doSendMagicEffect({x=1005, y=995, z=5}, CONST_ME_TELEPORT)
            doSendDistanceShoot(getThingPosition(other_item.uid), {x=1005, y=995, z=5}, CONST_ANI_ENERGY)
            doRemoveItem(other_item.uid)
        end
    end

    return true
end
