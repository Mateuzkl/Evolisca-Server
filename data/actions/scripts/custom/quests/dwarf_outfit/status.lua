local config = {
    [15471] = {
        storage = PlayerStorageKeys.dwarf_outfit_status_1
    },
    [15472] = {
        storage = PlayerStorageKeys.dwarf_outfit_status_2
    },
    [15473] = {
        storage = PlayerStorageKeys.dwarf_outfit_status_3
    },
    message = "You have done here."
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local item_uid = config[item.aid]
        if item_uid then
            if getPlayerStorageValue(cid, item_uid.storage) < 1 then
                setPlayerStorageValue(cid, item_uid.storage, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, config.message)
                doSendMagicEffect(getPlayerPosition(cid), CONST_ME_PURPLESD)
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already done from here.")
                doSendMagicEffect(getThingPos(cid), 2)
            end
        end
    end
    return true
end
