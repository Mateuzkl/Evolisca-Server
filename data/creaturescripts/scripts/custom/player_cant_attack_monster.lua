function onCombat(cid, target)
    local playerPos = getCreaturePosition(cid)
    if getTileThingByPos({x = playerPos.x, y = playerPos.y, z = playerPos.z}).aid == 10016 and isMonster(target) then
        doPlayerSendCancel(cid, "You may not attack monsters while you're here.")
        return false
    end
    return true
end