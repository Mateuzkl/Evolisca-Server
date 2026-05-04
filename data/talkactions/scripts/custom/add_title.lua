local config = {
    titles = {
        [1] = {name = "Admin", color = "#fc1303"},
        [2] = {name = "Community Manager", color = "#fc1303"},
        [3] = {name = "Gamemaster", color = "#fc1303"},
        [4] = {name = "Dungeon Master", color = "#fc1303"},
        [5] = {name = "Bosses Slayer", color = "#fc1303"},
        [6] = {name = "Grinding Machine", color = "#fc1303"},
        [7] = {name = "Talents Keeper", color = "#fc1303"},
        [8] = {name = "Wiki Legend", color = "#fc1303"},
        [9] = {name = "Legendary", color = "#fc1303"},
        [10] = {name = "Dark Master", color = "#fc1303"},
        [11] = {name = "Light Master", color = "#fc1303"},
        [12] = {name = "Millennium Hero", color = "#fc1303"},
        [13] = {name = "Wayseeker", color = "#fc1303"},
        [14] = {name = "The Pathfinder", color = "#fc1303"},
        [15] = {name = "The Conqueror", color = "#fc1303"},
        
    },
    titlesList = 879450,
    currentTitleStorage = 879471,
    currentTitleColorStorage = 879472
}

local function getTitleIdByName(name)
    for id, data in pairs(config.titles) do
        if data.name:lower() == name:lower() then
            return id
        end
    end
    return nil
end

local function getPlayerTitles(cid)
    local raw = getPlayerStorageValue(cid, config.titlesList)
    if raw == -1 or type(raw) ~= "string" or raw:sub(1, 1) ~= "[" then
        return {}
    end
    local success, result = pcall(json.decode, raw)
    return (success and type(result) == "table") and result or {}
end

function onSay(cid, words, param, channel)
    if getPlayerAccess(cid) <= 3 then
        return false
    end

    local playerName, titleName = param:match("^%s*([^,]+)%s*,%s*(.+)$")
    if not playerName or not titleName then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Usage: /addtitle PlayerName, TitleName")
        return true
    end

    local target = getPlayerByNameWildcard(playerName)
    if not isPlayer(target) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Player not found or not online.")
        return true
    end

    local titleId = getTitleIdByName(titleName)
    if not titleId then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Title '" .. titleName .. "' not found.")
        return true
    end

    local titles = getPlayerTitles(target)
    for _, id in ipairs(titles) do
        if id == titleId then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Player already has that title.")
            return true
        end
    end

    table.insert(titles, titleId)
    doPlayerSetStorageValue(target, config.titlesList, json.encode(titles))
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Title '" .. config.titles[titleId].name .. "' added to " .. getCreatureName(target) .. ".")
    return true
end
