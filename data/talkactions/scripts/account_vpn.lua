function onSay(cid, words, param, channel)
    if getPlayerGroupId(cid) < 5 then
        doPlayerSendCancel(cid, "Only admins can use this command.")
        return true
    end

    local players = getPlayersOnline()
    local accountMap = {}
    local warnings = {}

    for _, pid in ipairs(players) do
        local accId = getPlayerAccountId(pid)
        local ip = getPlayerIp(pid)
        local ipStr = doConvertIntegerToIp(ip)
        local name = getCreatureName(pid)

        if not accountMap[accId] then
            accountMap[accId] = {
                players = { name },
                ips = { [ipStr] = true }
            }
        else
            table.insert(accountMap[accId].players, name)
            accountMap[accId].ips[ipStr] = true
        end
    end

    for accId, data in pairs(accountMap) do
        local playerCount = #data.players
        local ipCount = 0
        for _ in pairs(data.ips) do ipCount = ipCount + 1 end

        if playerCount > 4 and ipCount > 1 then
            table.insert(warnings,
                string.format(
                    "[Bypass Detected] Account ID %d has %d characters online using %d IPs.\nNames: %s",
                    accId,
                    playerCount,
                    ipCount,
                    table.concat(data.players, ", ")
                )
            )
        end
    end

    if #warnings > 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "Players bypassing max IP limit:")
        for _, msg in ipairs(warnings) do
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, msg)
        end
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "No bypass detected. All accounts respect the 4-per-IP rule.")
    end

    return true
end
