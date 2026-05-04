local config = {
    -- annihilator1 quest
    [5000] = { -- item UID
        storage = PlayerStorageKeys.medusa_quest_check,
        msg = "You have found solar axe.",
        reward = 8925,
        attribute_point = true
    },
    -- annihilator1 quest
    [5001] = { -- item UID
        storage = PlayerStorageKeys.medusa_quest_check,
        msg = "You have found dark trinity mace.",
        reward = 8927,
        attribute_point = true
    },
    -- annihilator1 quest
    [5002] = { -- item UID
        storage = PlayerStorageKeys.medusa_quest_check,
        msg = "You have found the epiphany.",
        reward = 8931,
        attribute_point = true
    },
    -- annihilator1 quest
    [5003] = { -- item UID
        storage = PlayerStorageKeys.medusa_quest_check,
        msg = "You have found the ironworker.",
        reward = 8853,
        attribute_point = true
    },
    [5004] = { -- item UID
        storage = PlayerStorageKeys.medusa_quest_check,
        msg = "You have found Ferumbras' staff.",
        reward = 25420,
        attribute_point = true
    }
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(getCreatureStorage(cid, PlayerStorageKeys.medusa_third_boss) <= 0) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to defeat the final boss first.")
end

    if isPlayer(cid) then
        local item_uid = config[item.uid]
        if item_uid then
            local queststatus = getPlayerStorageValue(cid, item_uid.storage)
            if queststatus <= 0 then
                setPlayerStorageValue(cid, item_uid.storage, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_uid.msg)
                doPlayerAddItem(cid, item_uid.reward, 1)
                if item_uid.attribute_point == true then
                    addAttributePoint(cid)
                end
                doPlayerSaveEx(cid)
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "It is empty.")
            end
        end
    end
    return true
end