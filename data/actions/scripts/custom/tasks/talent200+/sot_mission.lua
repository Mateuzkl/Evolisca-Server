local config = {
    [63567] = {
        storage = PlayerStorageKeys.sot_npc_talent_2000_mission,
        reward = 38752,
        count = 1,
        attribute_point = true
    }

}


function onUse(cid, item, frompos, item2, topos)
    if isPlayer(cid) then
        local item_uid = config[item.uid]
        if item_uid then
            local queststatus = getPlayerStorageValue(cid, item_uid.storage)
            if queststatus <= 0 then
                setPlayerStorageValue(cid, item_uid.storage, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have found a "..getItemNameById(item_uid.reward)..".")
                doPlayerAddItem(cid, item_uid.reward, item_uid.count)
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
