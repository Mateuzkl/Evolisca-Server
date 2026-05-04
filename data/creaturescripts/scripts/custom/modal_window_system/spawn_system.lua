function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= HUNT_MODAL_ID then return false end
    if buttonId ~= 1 then return true end

    local voc = getBaseVocation(cid)
    local spawnTable = HUNT_SPAWN_POSITIONS[voc]
    if not spawnTable or not spawnTable[choiceId] then
        return doPlayerSendCancel(cid, "Invalid spawn selection.")
    end

    local info = HUNT_SPAWN_INFO[voc] and HUNT_SPAWN_INFO[voc][choiceId]
    local minLevel = info and info.level or 0
    local spawnName = info and info.name or ("Spawn " .. choiceId)

    if getPlayerLevel(cid) < minLevel then
        return doPlayerSendCancel(cid, "You must be at least level " .. minLevel .. " to choose this hunting ground.")
    end

    local playerId = getPlayerGUID(cid)
    local already = db.getResult("SELECT player_id FROM player_hunting_spawn WHERE player_id = "..playerId)
    if already:getID() ~= -1 then
        already:free()
        return doPlayerSendCancel(cid, "You already have a spawn.")
    end
    already:free()

    for slot = 1, #spawnTable[choiceId] do
        local check = db.getResult("SELECT player_id FROM player_hunting_spawn WHERE voc_id = "..voc.." AND spawn_id = "..choiceId.." AND slot_number = "..slot)
        if check:getID() == -1 then
            db.query("INSERT INTO player_hunting_spawn (player_id, voc_id, spawn_id, slot_number) VALUES ("..playerId..", "..voc..", "..choiceId..", "..slot..")")
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You selected '"..spawnName.."' (slot "..slot.."), use !spawnhunt command to enter your spawn.")

            local parchment = getPlayerItemById(cid, true, 46247)
            if parchment and parchment.uid > 0 then
                doRemoveItem(parchment.uid, 1)
            end
            return true
        end
        check:free()
    end

    return doPlayerSendCancel(cid, "That spawn is full. Contact admin to add more slots.")
end
