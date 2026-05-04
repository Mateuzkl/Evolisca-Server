local config = {
    [41519] = { -- power talents
        storage = PlayerStorageKeys.power_talent_token_use,
        how_many_tame_use = 50
    },
    -- mystic root
    [253790231] = { -- item UID
        storage = 56465465465454,
        how_many_tame_use = 100
    }
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local item_id = config[item.id]
        if item_id then
            if getPlayerStorageValue(cid, item_id.storage) < item_id.how_many_tame_use then
                addAttributePoint(cid)
                addAttributePoint(cid)
                doSendMagicEffect(getPlayerPosition(cid), 72)
                setPlayerStorageValue(cid, item_id.storage, getPlayerStorageValue(cid, item_id.storage)+1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have gained a talent point! You have used "..getPlayerStorageValue(cid, item_id.storage).." out of the maximum "..item_id.how_many_tame_use.." uses for this item.")
                doRemoveItem(item.uid, 1)
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already got "..item_id.how_many_tame_use.." points from these items.")
                doSendMagicEffect(getThingPos(cid), 2)
            end
        end
    end
    return true
end
