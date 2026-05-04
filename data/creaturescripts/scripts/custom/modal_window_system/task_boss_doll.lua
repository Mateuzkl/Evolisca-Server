function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= 1006 then
        return false
    end
    if buttonId == 2 then -- Teleport
        if(getPlayerItemCount(cid, 43148) >= 1) then
            doPlayerRemoveItem(cid, 43148, 1)
           doGratz(cid)
            doCreatureSetStorage(cid, bosses[choiceId].bossstorage, getCreatureStorage(cid, bosses[choiceId].bossstorage) + 2)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have successfully granted 2 permission for the ".. bosses[choiceId].bossNames .. " boss.")
        else
             doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have task doll.")
        end
    elseif buttonId == 255 then
        doPlayerPopupFYI(cid,"Please use a button.")
        sendCatacombWindow(cid)
    end
return true
end

