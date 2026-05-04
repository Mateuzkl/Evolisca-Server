function onThink(cid, interval)
    if not isPlayer(cid) then return false end
    if getPlayerStorageValue(cid, HUNT_TIMER_RUNNING) ~= 1 then return true end
    if not isInHuntSpawn(cid) then return true end

    local lastEntry = getPlayerStorageValue(cid, HUNT_ENTRY_TIME)
    if lastEntry <= 0 then
        setPlayerStorageValue(cid, HUNT_ENTRY_TIME, os.time())
        return true
    end

    local now = os.time()
    local sessionUsed = now - lastEntry
    if sessionUsed <= 0 then return true end

    local usedTotal = getPlayerStorageValue(cid, HUNT_TIME_STORAGE) + sessionUsed
    if usedTotal >= HUNT_TIME_LIMIT then
        setPlayerStorageValue(cid, HUNT_TIME_STORAGE, HUNT_TIME_LIMIT)
        setPlayerStorageValue(cid, HUNT_TIMER_RUNNING, 0)
        setPlayerStorageValue(cid, HUNT_ENTRY_TIME, 0)
        doTeleportThing(cid, TEMPLE_POSITION)
        doSendMagicEffect(getThingPos(cid), CONST_ME_TELEPORT)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Your 8 hours of hunting are over for today.")
    else
        setPlayerStorageValue(cid, HUNT_TIME_STORAGE, usedTotal)
        setPlayerStorageValue(cid, HUNT_ENTRY_TIME, now)
    end

    return true
end
