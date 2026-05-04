function onSay(cid, words, param)
    local voc = getPlayerVocation(cid)
    local spawnTable = HUNT_SPAWN_POSITIONS[voc]
    if not spawnTable then
        return doPlayerSendCancel(cid, "No spawn zones configured for your vocation.")
    end

    local msg = "[Spawn Slots for your vocation]\n"
    for spawnId = 1, 4 do
        local max = #(spawnTable[spawnId] or {})
        local result = db.getResult("SELECT COUNT(*) as count FROM player_hunting_spawn WHERE voc_id = "..voc.." AND spawn_id = "..spawnId)
        local used = result:getDataInt("count")
        result:free()

        local free = math.max(0, max - used)
        msg = msg .. "Spawn " .. spawnId .. ": " .. free .. " / " .. max .. " available\n"
    end

    doPlayerPopupFYI(cid, msg)
    return true
end
