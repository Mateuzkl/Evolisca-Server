function onSay(cid, words, param)
if words == "!antibot" then
        if getPlayerStorageValue(cid, ATIVO_BOT_STORAGE) ~= 1 then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "No Anti-Bot active.")
            return true
        end

        local expected = captchaStorage[cid]
        if not expected then return true end

        if param ~= expected then
            local tries = getPlayerStorageValue(cid, TRYS_BOT_STORAGE) - 1
            setPlayerStorageValue(cid, TRYS_BOT_STORAGE, tries)
            if tries <= 0 then
                handleWarnings(cid, "Failed Anti-Bot captcha (3 attempts).")
                setPlayerStorageValue(cid, ATIVO_BOT_STORAGE, 0)
                captchaStorage[cid] = nil
                doSendPlayerExtendedOpcode(cid, 168, "stop")
                return true
            end
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "Wrong captcha. Attempts left: " .. tries)
            doSendPlayerExtendedOpcode(cid, 168, "wrong")
            return true
        end

        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Anti-Bot] Verification complete.")
        setPlayerStorageValue(cid, ATIVO_BOT_STORAGE, 0)
        setPlayerStorageValue(cid, TRYS_BOT_STORAGE, 0)
        captchaStorage[cid] = nil
        doSendPlayerExtendedOpcode(cid, 168, "stop")
    end
    return true
end
