local config = {
    [15461] = {
        storage = PlayerStorageKeys.first_tree_rorc_talent_2000_mission
    },
    [15462] = {
        storage = PlayerStorageKeys.second_tree_rorc_talent_2000_mission
    },
    [15463] = {
        storage = PlayerStorageKeys.third_tree_rorc_talent_2000_mission
    },
    [15464] = {
        storage = PlayerStorageKeys.four_tree_rorc_talent_2000_mission
    },
    [15465] = {
        storage = PlayerStorageKeys.five_tree_rorc_talent_2000_mission
    },
    message = "You have touched the tree."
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
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already found this tree.")
                doSendMagicEffect(getThingPos(cid), 2)
            end
        end
    end
    return true
end
