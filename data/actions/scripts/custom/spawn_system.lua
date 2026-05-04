function onUse(cid, item)
    if not isPlayer(cid) then
        return true
    end

if not (getHoldingPlayer(item.uid) == cid) then
      return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to carry item before using it.")
  end
  
    local playerId = getPlayerGUID(cid)
    local result = db.getResult("SELECT spawn_id FROM player_hunting_spawn WHERE player_id = "..playerId)
    if result:getID() ~= -1 then
        result:free()
        doPlayerSendCancel(cid, "You have already selected a hunting ground.")
        return true
    end
    result:free()

    sendHuntingSpawnWindow(cid)
    return true
end
