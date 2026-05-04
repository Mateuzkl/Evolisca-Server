function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not isPlayer(cid) then
        return false
    end

    if getPlayerFreeCap(cid) < 100 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Please make sure that you have free capacity.")
        return true
    end

    if getAllContainerFree(cid) < 1 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Please make sure that you have free slots.")
        return true
    end

    if getPlayerStorageValue(cid, PlayerStorageKeys.infinity_exp_bos_quest) <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a " .. getItemNameById(45936) .. ".")

        local result = doPlayerAddItem(cid, 45936, 1)
        if result > 0 then
            local number = getPlayerGUID(cid)
            doItemSetAttribute(result, "ownerid", number)
        end

        addAttributePoint(cid)
        doPlayerSaveEx(cid)
        setPlayerStorageValue(cid, PlayerStorageKeys.infinity_exp_bos_quest, 1)
    else
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "It is empty.")
    end

    return true
end
