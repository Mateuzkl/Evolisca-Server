function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= 1003 then
        return false
    end
    if buttonId == 2 then -- Teleport
        if getCreatureStorage(cid, POINTSSTORAGE) >= bosses[choiceId].bosspoints then
           doGratz(cid)
            doCreatureSetStorage(cid, bosses[choiceId].bossstorage, getCreatureStorage(cid, bosses[choiceId].bossstorage) + 1)
            doCreatureSetStorage(cid, POINTSSTORAGE, getCreatureStorage(cid, POINTSSTORAGE) - bosses[choiceId].bosspoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have successfully granted permission for the ".. bosses[choiceId].bossNames .. " boss.")
        else
             doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough task points.")
        end
    elseif buttonId == 255 then
        doPlayerPopupFYI(cid,"Please use a button.")
        sendCatacombWindow(cid)
    end
return true
end

