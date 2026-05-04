function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= 1001 then
        return false
    end
     if(exhaustion.check(cid, PlayerStorageKeys.module_exhausted)) then
                    return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                end

exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)
    if buttonId == 2 then -- Teleport
        if getCreatureStorage(cid, places[choiceId].placeStorage) == 1 then
           doSendMagicEffect(thingPos(cid), CONST_ME_TELEPORT)
            doTeleportThing(cid, places[choiceId].placepos, true, true)
            --doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, 'You have succesfully teleported to ' .. places[choiceId].placeName .. '.')
            doSendMagicEffect(places[choiceId].placepos, CONST_ME_TELEPORT)
        else
            sendCatacombWindow(cid)
        end
    elseif buttonId == 255 then
        doPlayerPopupFYI(cid,"Please use a button.")
        sendCatacombWindow(cid)
    end
return true
end