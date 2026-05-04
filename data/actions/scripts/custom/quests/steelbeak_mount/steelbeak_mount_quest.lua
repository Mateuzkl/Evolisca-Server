local config = {
    -- armoured war horse
    [23541] = {
        storage = PlayerStorageKeys.steelbeak_mount_quest,
        msg = "You have got Steelbeak mount.",
        cancel_msg = "It is empty.",
        mount_id = 34
    },
    -- shadow draptor
    [12506032] = {
        storage = PlayerStorageKeys.shadow_draptor_mount_storage,
        msg = "You have got shadow draptor mount.",
        cancel_msg = "You already have shadow draptor mount.",
        mount_id = 4
    }
}


function onUse(cid, item, frompos, item2, topos)
    if isPlayer(cid) then
        local item_id = config[item.uid]
        if getPlayerStorageValue(cid, item_id.storage) < 1 then
            setPlayerStorageValue(cid, item_id.storage, 1)
            doPlayerAddMount(cid, item_id.mount_id)
            doSendMagicEffect(getPlayerPosition(cid), 28)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.msg)
            addAttributePoint(cid)
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_id.cancel_msg)
            doSendMagicEffect(getPlayerPosition(cid), 2)
        end
    end
    return true
end
