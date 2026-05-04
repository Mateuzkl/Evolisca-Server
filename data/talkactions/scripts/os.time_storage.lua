function string:split(sep)
    local result = {}
    for part in string.gmatch(self, "([^" .. sep .. "]+)") do
        table.insert(result, part)
    end
    return result
end

function onSay(cid, words, param, channel)
    if getPlayerAccess(cid) < 5 then
        return doPlayerSendCancel(cid, "Only admins can use this command.")
    end

    local parts = param:split(",")
    if #parts < 3 then
        return doPlayerSendCancel(cid, "Invalid format. Use /storage name,storage,duration.")
    end

    local targetName = parts[1]:gsub("^%s*(.-)%s*$", "%1")
    local storageKey = tonumber(parts[2])
    local duration = tonumber(parts[3])

    if not storageKey or not duration then
        return doPlayerSendCancel(cid, "Storage key and duration must be numbers.")
    end

    local target = getPlayerByNameWildcard(targetName)
    if not isPlayer(target) then
        return doPlayerSendCancel(cid, "Player not found or not online.")
    end

    local expireTime = os.time() + duration
    setPlayerStorageValue(target, storageKey, expireTime)

    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Set storage " .. storageKey .. " on " .. getCreatureName(target) .. " for " .. duration .. " seconds.")
    doPlayerSendTextMessage(target, MESSAGE_STATUS_CONSOLE_ORANGE, "You received timed storage [" .. storageKey .. "] for " .. duration .. " seconds.")
    return true
end