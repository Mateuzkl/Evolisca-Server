function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

    if spawnTeleportPositions[item.actionid] then
        setPlayerStorageValue(cid, 679235, item.actionid) -- store the origin AID for later
        sendNobotSpawnWindow(cid)
    end

    return true
end
