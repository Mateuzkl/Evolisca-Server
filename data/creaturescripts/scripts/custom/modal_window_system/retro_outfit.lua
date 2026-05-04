function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= 1005 then
        return false
    end
    if buttonId == 2 then -- Teleport 28308
        if getPlayerItemCount(cid, 28308) >= 1 and getCreatureStorage(cid, retro[choiceId].outfitstorage) <= 0 then
           setPlayerStorageValue(cid,  retro[choiceId].outfitstorage, 1)
           doPlayerRemoveItem(cid, 28308, 1)
           addAttributePoint(cid)
         doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, 'Congratulations! You have unlocked ' .. retro[choiceId].outfitname .. ' Outfit.')
        else
          doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have retro outfit doll.")
        end
    elseif buttonId == 255 then
        doPlayerPopupFYI(cid,"Please use a button.")
        sendRetroWindow(cid)
    end
return true
end