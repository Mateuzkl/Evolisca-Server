function onSay(cid, words, param)
	    if (param == '') then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "invalid player name.")
        return true
    end
    local tid = getPlayerByNameWildcard(param)
    if(not tid or (isPlayerGhost(tid) and getPlayerGhostAccess(tid) > getPlayerGhostAccess(cid))) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Player " .. param .. " not found.")
        return true
    end

		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, " [" .. param.. "] loot rate = " .. tonumber(doPlayerGetSpecialRateLoot(tid) +1)..", Exp rate = "..getPlayerExpRate(tid)..".")

	return true
end
