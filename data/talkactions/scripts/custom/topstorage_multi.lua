function onSay(cid, words, param, channel)
    if param == "" then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Usage: !topstorage number of storage ...")
        return true
    end

    local keys = {}
    for key in param:gmatch("%d+") do
        table.insert(keys, tonumber(key))
    end

    if #keys == 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid input.")
        return true
    end

    -- Build dynamic SQL query
    local keyList = table.concat(keys, ",")
    local query = [[
        SELECT p.name, SUM(CAST(s.value AS UNSIGNED)) AS total
        FROM player_storage s
        JOIN players p ON p.id = s.player_id
        WHERE s.key IN (%s)
        GROUP BY s.player_id
        ORDER BY total DESC
        LIMIT 10;
    ]]
    query = string.format(query, keyList)

    local result = db.getResult(query)
    if not result or result:getID() == -1 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "No data found for the given keys.")
        return true
    end

    local msg = "Top 10 Players by Storage (" .. param .. "):\n"
    local rank = 1
    repeat
        local name = result:getDataString("name")
        local total = result:getDataInt("total")
        msg = msg .. rank .. ". " .. name .. "  " .. total .. "\n"
        rank = rank + 1
    until not result:next()
    result:free()

    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, msg)
    return true
end
