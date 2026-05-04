local config = {
    -- promotion emblem
    [29216] = {
        level_to_use = 250,
        level_message = "Sorry, you need level 250 to can use this medal.",
        promotion_level = 1,
        old_promotion_level = 0,
        sorcerer_id = 1,
        sorcerer_msg = "You have been promoted to master sorcerer.",
        druid_id = 2,
        druid_msg = "You have been promoted to elder druid.",
        paladin_id = 3,
        paladin_msg = "You have been promoted to royal paladin.",
        knight_id = 4,
        knight_msg = "You have been promoted to elite knight.",
        cancel_msg = "Sorry, you need the previous promotion.",
        cancel_msg_promoted = "Sorry, you already promoted."
    },
    -- promotion scroll
    [25427] = {
        level_to_use = 820,
        level_message = "Sorry, you need level 820 to can use this scroll.",
        promotion_level = 2,
        old_promotion_level = 1,
        sorcerer_id = 5,
        sorcerer_msg = "You have been promoted to wizard.",
        druid_id = 6,
        druid_msg = "You have been promoted to priest.",
        paladin_id = 7,
        paladin_msg = "You have been promoted to archer.",
        knight_id = 8,
        knight_msg = "You have been promoted to crusader.",
        cancel_msg = "Sorry, you need the previous promotions.",
        cancel_msg_promoted = "Sorry, you already promoted."
    } 
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local item_id = config[item.id]
        if item_id then
            if getPlayerPromotionLevel(cid) < item_id.old_promotion_level then
                return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.level_message)
            end
            if getPlayerLevel(cid) < item_id.level_to_use then
                return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.cancel_msg)
            end
            if getPlayerPromotionLevel(cid) >= item_id.promotion_level then
                return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.cancel_msg_promoted)
            end
            if getPlayerPromotionLevel(cid) == item_id.old_promotion_level then
                local get_voc = getPlayerVocation(cid)
                if get_voc == item_id.sorcerer_id then
                    doRemoveItem(item.uid, 1)
                    setPlayerPromotionLevel(cid, item_id.promotion_level)
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.sorcerer_msg)
                elseif get_voc == item_id.druid_id then
                    doRemoveItem(item.uid, 1)
                    setPlayerPromotionLevel(cid, item_id.promotion_level)
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.druid_msg)
                elseif get_voc == item_id.paladin_id then
                    doRemoveItem(item.uid, 1)
                    setPlayerPromotionLevel(cid, item_id.promotion_level)
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.paladin_msg)
                elseif get_voc == item_id.knight_id then
                    doRemoveItem(item.uid, 1)
                    setPlayerPromotionLevel(cid, item_id.promotion_level)
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.knight_msg)
                end
            end
        end
    end
    return true
end
