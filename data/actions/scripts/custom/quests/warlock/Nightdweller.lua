local config = {
    [23544] = {
        storage = PlayerStorageKeys.first_anvil_nightdweller_quest_storage
    },
    [23545] = {
        storage = PlayerStorageKeys.second_anvil_nightdweller_quest_storage
    },
    [23546] = {
        storage = PlayerStorageKeys.third_anvil_nightdweller_quest_storage
    },
    [23547] = {
        storage = PlayerStorageKeys.fourth_anvil_nightdweller_quest_storage
    },
    message = "You have touched the statue."
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local item_uid = config[item.uid]
        if item_uid then
            if getPlayerStorageValue(cid, item_uid.storage) < 1 then
                setPlayerStorageValue(cid, item_uid.storage, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, config.message)
                doSendMagicEffect(getPlayerPosition(cid), CONST_ME_PURPLESD)
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already got it.")
                doSendMagicEffect(getThingPos(cid), 2)
            end
        end
    end
    return true
end
