function onUse(cid, item)
        if not (getHoldingPlayer(item.uid) == cid) then
      return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to carry item before using it.")
  end

    local playerId = getPlayerGUID(cid)
    local result = db.getResult("SELECT * FROM player_hunting_spawn WHERE player_id = "..playerId)
    if result:getID() == -1 then
        return doPlayerSendCancel(cid, "You don't have a hunting ground assigned.")
    end
    result:free()

    db.query("DELETE FROM player_hunting_spawn WHERE player_id = "..playerId)

    doRemoveItem(item.uid, 1)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your spawn has been reset. You may now choose a new hunting ground.")
    sendHuntingSpawnWindow(cid) -- opens the spawn selector again
    return true
end
