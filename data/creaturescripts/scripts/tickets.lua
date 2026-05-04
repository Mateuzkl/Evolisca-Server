local ticketOpcode = 185
local cooldownSeconds = 5
local function sendTicketData(cid, action, data)
        doSendPlayerExtendedOpcode(cid, ticketOpcode, json.encode({
            action = action,
            data = data
        }))
end

local function handleRequestTickets(cid)
    local query
    if getPlayerGroupId(cid) >= 2 then
        query = "SELECT * FROM player_tickets WHERE status = 'OPEN' ORDER BY created_at DESC"
    else
        query = "SELECT * FROM player_tickets WHERE player_id = " .. getPlayerGUID(cid) .. " AND status = 'OPEN' ORDER BY created_at DESC"
    end

    local tickets = {}
    local resultId = db.storeQuery(query)
    if resultId then
        repeat
            tickets[#tickets+1] = {
                id = result.getDataInt(resultId, "id"),
                name = result.getDataString(resultId, "player_name"),
                topic = result.getDataString(resultId, "topic"),
                issue = result.getDataString(resultId, "issue"),
                date = os.date("%Y%m%d%H%M%S", result.getDataInt(resultId, "created_at")),
                status = result.getDataString(resultId, "status")
            }
        until not result.next(resultId)
        result.free(resultId)
    end

    sendTicketData(cid, "open", tickets)
end

local function handleCreateTicket(cid, data)
    local resultId = db.storeQuery("SELECT created_at FROM player_tickets WHERE player_id = " .. getPlayerGUID(cid) .. " ORDER BY created_at DESC LIMIT 1")
    if resultId then
        local lastTicketTime = result.getDataInt(resultId, "created_at")
        if os.time() - lastTicketTime < cooldownSeconds then
            local remaining = cooldownSeconds - (os.time() - lastTicketTime)
            local hours = math.floor(remaining / 3600)
            local minutes = math.floor((remaining % 3600) / 60)
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "You must wait " .. hours .. " hours and " .. minutes .. " minutes before submitting another ticket.")
            result.free(resultId)
            return
        end
        result.free(resultId)
    end

    db.executeQuery("INSERT INTO player_tickets (player_id, player_name, topic, issue, created_at) VALUES (" ..
        getPlayerGUID(cid) .. ", " ..
        db.escapeString(getCreatureName(cid)) .. ", " ..
        db.escapeString(data.topic) .. ", " ..
        db.escapeString(data.text) .. ", " ..
        os.time() .. ")")

    sendTicketData(cid, "ticketCreated")
end

local function handleCloseTicket(cid, ticketId)
    if getPlayerGroupId(cid) < 6 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, "You don't have permission to close tickets")
        return
    end

    db.executeQuery("UPDATE player_tickets SET status = 'CLOSED', closed_by = " .. 
        db.escapeString(getCreatureName(cid)) .. " WHERE id = " .. ticketId)
    
    -- Notify all online staff
    local players = getPlayersOnline()
    for _, targetCid in ipairs(players) do
        if targetCid and getPlayerGroupId(targetCid) >= 6 then -- currently only admin
            handleRequestTickets(targetCid)
        end
    end
end

function onExtendedOpcode(cid, opcode, buffer)
    if opcode ~= ticketOpcode then return true end

    local success, data = pcall(json.decode, buffer)
    if not success then
        print("Ticket system JSON decode error: " .. buffer)
        return true
    end

    if data.action == "createTicket" then
        handleCreateTicket(cid, data.data)
    elseif data.action == "openTicket" then
        handleRequestTickets(cid)
    elseif data.action == "closeTicket" then
        handleCloseTicket(cid, tonumber(data.data))
    end

    return true
end