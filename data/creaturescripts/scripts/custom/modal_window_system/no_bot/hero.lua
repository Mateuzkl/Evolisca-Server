function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId == MODAL_NOBOT_ID then
        local originAid = getPlayerStorageValue(cid, 679235)
        local spawn = spawnTeleportPositions[originAid]

        if spawn then
            local targetPos
            if buttonId == 1 then
                targetPos = spawn.nobot
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have chosen the No-Bot Spawn.")
            elseif buttonId == 2 then
                targetPos = spawn.normal
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have chosen the Normal Spawn.")
            end

            if targetPos then
                doTeleportThing(cid, targetPos)
                doSendMagicEffect(targetPos, CONST_ME_TELEPORT)
            end
        end

        return true
    end

    return false
end
