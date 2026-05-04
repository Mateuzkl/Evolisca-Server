function onSay(cid, words, param, channel)
    local t = string.explode(param, ",")
    local premiumPoints = getPlayerPoints(cid)
    local points = getPlayerPoints(cid)
    local player, balance, pid = getPlayerByName(t[1]), tonumber(t[2]), getPlayerByNameWildcard(t[1])
    
    if param == "" then
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end
      
    if t[1] == "" then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Player does not exist.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
   end
  
    if player == cid then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot transfer premium points to yourself.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
   end

    if balance <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Missing amount of premium points.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end


    if (not pid or (isPlayerGhost(pid) and getPlayerGhostAccess(pid) > getPlayerGhostAccess(cid))) then   
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Player does not exist.") 
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints) 
        return true  
    end

    if getPlayerAccountId(cid) == getPlayerAccountId(player) then 
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot transfer premium points to a character in the same account.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end

    local pointtrans = getPlayerPoints(player)
    if points >= balance then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have transferred " .. t[2] .. " premium point(s) to " .. t[1] .. " successfully.")
        local transpayment = points - balance
        setPlayerPoints(cid, transpayment)
        pointtrans = (pointtrans+balance)
        setPlayerPoints(player, pointtrans)
        doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Player (" .. getPlayerName(cid) .. ") transferred "..t[2].." premium point(s) to you.")
    else
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
   end
   return true
end
