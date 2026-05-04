function onSay(cid, words, param, channel)
    local in_no_bot_area = {}
    local storageKey = 679233

    for _, pid in ipairs(getPlayersOnline()) do
        if isInBotCheckArea(pid) and getPlayerStorageValue(pid, storageKey) > 0 then
            table.insert(in_no_bot_area, getCreatureName(pid))
        end
    end

    if #in_no_bot_area == 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "No players in bot area.")
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "Players in bot area: " .. table.concat(in_no_bot_area, ", "))
    end

    return true
end
