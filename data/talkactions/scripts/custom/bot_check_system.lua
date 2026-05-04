function onSay(cid, words, param)
if words == "/antibot" then
    if getPlayerGroupId(cid) <= 3 then
        doPlayerSendCancel(cid, "You don't have access.")
        return true
    end

    if param == "" then
        doPlayerSendCancel(cid, "Usage: /antibot <player>")
        return true
    end

    local target = getPlayerByNameWildcard(param)
    if not target then
        doPlayerSendCancel(cid, "Player not found.")
        return true
    end

    if getPlayerGroupId(target) >= 4 then
        doPlayerSendCancel(cid, "You cannot test staff.")
        return true
    end

    if not isInBotCheckArea(target) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Target is not in the Anti-Bot zone")
        return true
    end

    if getPlayerStorageValue(target, ATIVO_BOT_STORAGE) == 1 then
        doPlayerSendCancel(cid, "Anti-Bot is already active for this player.")
        return true
    end

    verifyBot(target)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Anti-Bot activated for " .. getCreatureName(target))
end

    return true
end
