function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(isPlayer(cid)) then
        local specs = getSpectators({x = 378, y = 536, z = 12}, 10, 10)
        local done = true
        if(specs ~= nil) then
            for _, pid in ipairs(specs) do
                if (isMonster(pid)) then
                    done = false
                    break
                end
            end
            if(done) then
                if getPlayerStorageValue(cid, PlayerStorageKeys.nightdweller_quest_reward) <= 0 then
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a "..getItemNameById(45851)..".")   
            addAttributePoint(cid)
            doPlayerSaveEx(cid)
            setPlayerStorageValue(cid, PlayerStorageKeys.nightdweller_quest_reward, 1)
            doPlayerAddItem(cid, 45851, 1)
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "It is empty.")
            end
            else
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
                return false
            end
        end
    end
    return true
end
