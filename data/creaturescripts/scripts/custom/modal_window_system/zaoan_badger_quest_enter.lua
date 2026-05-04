local config = {
    itemRequired = 40407, -- Item ID required to initially enter
    teleportTo = {x = 161, y = 607, z = 12}, -- Destination coordinates
    teleportfrompos = {x = 168, y = 578, z = 12}, -- Destination coordinates
    storageKey = PlayerStorageKeys.zaoan_badger_quest_enter, -- Storage key to track entry
    storageValue = 1, -- Value to set when the player meets the requirements
    errorMessage = "You need to possess 600 Star Coins to access the portal!",
    completionMessage = "You have unlocked access to the portal!"
}

function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= 1008 then
        return false
    end
        if(exhaustion.check(cid, PlayerStorageKeys.module_exhausted)) then
                    return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                end

exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)

 if buttonId == 1 then
    doTeleportThing(cid, config.teleportfrompos)
        end
        
    if buttonId == 2 then -- Teleport
         if canPayStar(cid, 600) then
        if doPayStar(cid, 600) then
            doCreatureSetStorage(cid, PlayerStorageKeys.zaoan_badger_quest_enter, 1)
            doTeleportThing(cid, config.teleportTo)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, config.completionMessage)
        else
            doPlayerSendCancel(cid, "Failed to process payment.")
            doTeleportThing(cid, config.teleportfrompos)
        end
    else
        doTeleportThing(cid, config.teleportfrompos)
        doPlayerSendCancel(cid, config.errorMessage)
    end
    elseif buttonId == 255 then
        doPlayerPopupFYI(cid,"Please use a button.")
        sendCatacombWindow(cid)
    end
return true
end

