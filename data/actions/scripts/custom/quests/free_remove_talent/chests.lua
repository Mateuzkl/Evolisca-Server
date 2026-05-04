local config = {
    [23565] = {
        storage = PlayerStorageKeys.free_talent_quest_first_chest,
        message = "You have found the first chest and earned a talent point."
    },
    [23566] = {
        storage = PlayerStorageKeys.free_talent_quest_second_chest,
        message = "You have found the second chest and earned a talent point."
    },
    [23567] = {
        storage = PlayerStorageKeys.free_talent_quest_third_chest,
        message = "You have found the third chest and earned a talent point."
    }
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local chest = config[item.uid]
        if chest then
            if getPlayerStorageValue(cid, chest.storage) < 1 then
                setPlayerStorageValue(cid, chest.storage, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, chest.message)
                doSendMagicEffect(getPlayerPosition(cid), 351)
                addAttributePoint(cid)
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "It is empty.")
            end
        end
    end
    return true
end
