function onSay(cid, words, param)

	local t = string.explode(param, ",")
	if param == '' then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Missing params.")
		return true
	end  
	local player,balance,pid = getPlayerByName(t[1]),t[2],getPlayerByNameWildcard(t[1])  
	if(not pid or (isPlayerGhost(pid) and getPlayerGhostAccess(pid) > getPlayerGhostAccess(cid))) then   
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "That players doesnt exist or is offline.")  
		return TRUE  
	end
		if (words == "/getpoints") then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "player "..t[1].." have "..getPlayerPoints(player).." premium points.")
	return true 
	end
	if t[2] == null then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Missing ammount of points.")
		return TRUE
	end 
	local points = getPlayerPoints(player)
	local tibiaCoins = getPlayerPoints(player)
	local name = getPlayerName(cid)
	if(words == "/addpoints")then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You added "..balance.." premium points to "..t[1].."\'s account.")
		doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "You got "..balance.." premium points from "..name..".")
		points = (points+balance)
		setPlayerPoints(player, points)	
	elseif (words == "/removepoints") then
		points = (points-balance)
		if points < 0 then
			doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, ""..name.." removed all your premium points.")
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You removed all "..t[1].."\'s account premium points.")
			setPlayerPoints(player, 0)
		else	
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You removed "..balance.." premium points to "..t[1].."\'s account.")
			setPlayerPoints(player, points)
			doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, ""..name.." removed "..balance.." premium points from your account.")
		end
	end
	return true   
end  
