 HORARIO_BOT_STORAGE = 679236
 ATIVO_BOT_STORAGE = 679237
 TRYS_BOT_STORAGE = 679238
 WARNINGS_STORAGE = 679239
 WARNINGS_RESET_TIME = 679240
 FORCE_LOGOUT_STORAGE = 679241

 MAX_WARNINGS = 1
 RESET_DAYS = 3
 captchaStorage = {}

BOT_CHECK_AREA_FROM = {x = 18417, y = 16613, z = 7}
BOT_CHECK_AREA_TO   = {x = 20838, y = 18474, z = 15}

function isInBotCheckArea(cid)
    local pos = getCreaturePosition(cid)
    return pos.x >= BOT_CHECK_AREA_FROM.x and pos.x <= BOT_CHECK_AREA_TO.x
       and pos.y >= BOT_CHECK_AREA_FROM.y and pos.y <= BOT_CHECK_AREA_TO.y
       and pos.z >= BOT_CHECK_AREA_FROM.z and pos.z <= BOT_CHECK_AREA_TO.z
end



function generateCaptcha()
    local charset = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    local captcha = ""
    for i = 1, math.random(4, 6) do
        local index = math.random(1, #charset)
        captcha = captcha .. charset:sub(index, index)
    end
    return captcha
end

function resetWarnings(cid)
    local lastReset = getPlayerStorageValue(cid, WARNINGS_RESET_TIME)
    if lastReset == -1 or os.time() >= (lastReset + (RESET_DAYS * 86400)) then
        setPlayerStorageValue(cid, WARNINGS_STORAGE, 0)
        setPlayerStorageValue(cid, WARNINGS_RESET_TIME, os.time())
    end
end

 function banPlayer(cid, reason)
    local accountId = getPlayerAccountId(cid)
    if accountId == 0 then return false end

    local check = db.getResult("SELECT 1 FROM `bans` WHERE `type` = 3 AND `value` = " .. accountId .. " AND `active` = 1")
    if check:getID() ~= -1 then
        check:free()
        return false
    end

    local banDuration = 1 * 86400
    local now = os.time()
    local expires = now + banDuration

    db.executeQuery(string.format(
        "INSERT INTO `bans` (`type`, `value`, `param`, `active`, `expires`, `added`, `admin_id`, `comment`, `reason`, `action`, `statement`) " ..
        "VALUES (3, %d, 0, 1, %d, %d, 0, %s, 0, 0, '')",
        accountId,
        expires,
        now,
        db.escapeString(reason)
    ))

    -- 🔊 Broadcast before kicking
    doBroadcastMessage("[Anti-Bot] Player " .. getCreatureName(cid) .. " has been banned for botting.", MESSAGE_STATUS_WARNING)

    -- Kick all players from this account
    for _, pid in ipairs(getPlayersOnline()) do
        if getPlayerAccountId(pid) == accountId then
            doSendMagicEffect(getCreaturePosition(pid), CONST_ME_MAGIC_RED)
            setPlayerStorageValue(pid, FORCE_LOGOUT_STORAGE, 1)
            doRemoveCreature(pid, true)
        end
    end

    print("[Anti-Bot] Banned account ID:", accountId, "Reason:", reason)
    return true
end



function handleWarnings(cid, reason)
    if getPlayerGroupId(cid) >= 4 then return true end

    resetWarnings(cid)
    local warnings = getPlayerStorageValue(cid, WARNINGS_STORAGE)
    if warnings < 0 then warnings = 0 end
    warnings = warnings + 1
    setPlayerStorageValue(cid, WARNINGS_STORAGE, warnings)

    if warnings >= MAX_WARNINGS then
        banPlayer(cid, "Too many warnings: " .. reason)
        return false
    end

    return true
end

function checkCaptchaTimeout(cid)
    if not isPlayer(cid) then return end
    if not isInBotCheckArea(cid) then return end

    local isCaptchaActive = getPlayerStorageValue(cid, ATIVO_BOT_STORAGE)
    if isCaptchaActive ~= 1 then return end

    local expirationTime = getPlayerStorageValue(cid, HORARIO_BOT_STORAGE)
    if expirationTime <= 0 then return end

    if os.time() >= expirationTime then
    if isCreature(cid) and isPlayer(cid) then
        handleWarnings(cid, "Failed Anti-Bot captcha (timeout).")
        setPlayerStorageValue(cid, ATIVO_BOT_STORAGE, -1)
        doSendPlayerExtendedOpcode(cid, 168, "stop")
    end

    -- Always clear cached captcha to prevent memory leak
    captchaStorage[cid] = nil
end
end

function verifyBot(cid)
    if not isInBotCheckArea(cid) then
        return false
    end

    local captcha = generateCaptcha()
    captchaStorage[cid] = captcha

    setPlayerStorageValue(cid, ATIVO_BOT_STORAGE, 1)
    setPlayerStorageValue(cid, TRYS_BOT_STORAGE, 3)
    setPlayerStorageValue(cid, HORARIO_BOT_STORAGE, os.time() + 60)

    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Anti-Bot] Please solve the captcha.")
    doSendPlayerExtendedOpcode(cid, 167, captcha .. ",60")

    addEvent(checkCaptchaTimeout, 60 * 1000, cid)
end

