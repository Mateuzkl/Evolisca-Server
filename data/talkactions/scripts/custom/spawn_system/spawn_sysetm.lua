dofile("data/lib/spawn_system.lua")
function onSay(cid, words, param)
    local poss = getThingPosition(cid)
    local tile_info = getTileInfo(poss)
    if not (tile_info.protection) then
        return doPlayerSendCancel(cid, "Cannot be use this command out of protection zone!")
    end

        if (exhaustion.get (cid, 99911)) then
        doPlayerSendCancel (cid, "You must wait "..exhaustion.get (cid, 99911).. " to use this command again!")
return true
end
exhaustion.set(cid, 99911, 5)

    local voc = getBaseVocation(cid)
    local playerId = getPlayerGUID(cid)

    local result = db.getResult("SELECT spawn_id, slot_number FROM player_hunting_spawn WHERE player_id = "..playerId)
    if result:getID() == -1 then
        return doPlayerSendCancel(cid, "You haven't selected a hunting ground.")
    end

    local spawnId = result:getDataInt("spawn_id")
    local slot = result:getDataInt("slot_number")
    result:free()

    local pos = HUNT_SPAWN_POSITIONS[voc] and HUNT_SPAWN_POSITIONS[voc][spawnId] and HUNT_SPAWN_POSITIONS[voc][spawnId][slot]
    if not pos then
        return doPlayerSendCancel(cid, "Your spawn position could not be found.")
    end

    -- Daily reset
    local today = tonumber(os.date("%Y%m%d"))
    if getPlayerStorageValue(cid, HUNT_DATE_STORAGE) ~= today then
        setPlayerStorageValue(cid, HUNT_DATE_STORAGE, today)
        setPlayerStorageValue(cid, HUNT_TIME_STORAGE, 0)
    end

    local usedTime = getPlayerStorageValue(cid, HUNT_TIME_STORAGE)
    if usedTime >= HUNT_TIME_LIMIT then
        return doPlayerSendCancel(cid, "You have used your 8 hours of hunting time today.")
    end

    -- Mark start time
    setPlayerStorageValue(cid, HUNT_ENTRY_TIME, os.time())
    setPlayerStorageValue(cid, HUNT_TIMER_RUNNING, 1)

    doTeleportThing(cid, pos)
    doSendMagicEffect(pos, CONST_ME_TELEPORT)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Teleported to your hunting ground. Remaining time: " ..
        math.floor((HUNT_TIME_LIMIT - usedTime)/60) .. " minutes.")
    return true
end
