local config = {
    watchedPos = {x = 16486, y = 16570, z = 7},
    itemId = 45708,
    removeAfterSeconds = 60,
    countdownPosition = {x = 16485, y = 16571, z = 7}
}

function showCountdown(seconds)
    if seconds < 0 then return end

    doSendAnimatedText(config.countdownPosition, tostring(seconds), COLOR_LIGHTBLUE)
    addEvent(showCountdown, 1000, seconds - 1)
end

function onAddItem(moveitem, tileitem, position)
    if moveitem.itemid == config.itemId then
        local specs = getSpectators(config.watchedPos, 10, 10, false)
        if specs then
            for _, pid in ipairs(specs) do
                if isPlayer(pid) then
                    doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "You have 60 seconds from now, you must use the lever before time runs out!.")
                end
            end
        end
        doRemoveItem(moveitem.uid)
        doSetStorage(17576, os.time() + config.removeAfterSeconds)
        showCountdown(config.removeAfterSeconds) -- start countdown
    else
        doRemoveItem(moveitem.uid)
        doSendMagicEffect(position, CONST_ME_POFF)
    end
    return true
end
