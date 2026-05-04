local config = {
	exhaustionInSeconds = 2,
	storage = PlayerStorageKeys.guild_broadcast_exhaustion
}


function onSay(cid, words, param)
	if(exhaustion.check(cid, config.storage) == true) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can use guild broadcast once time every " .. config.exhaustionInSeconds .. " seconds.")
		return true
	end

	local playerGuild = getPlayerGuildId(cid)
	if(playerGuild == false) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Sorry, you're not in a guild.")
		return true
	end

	local playerGuildLevel = getPlayerGuildLevel(cid)
	if(playerGuildLevel < GUILDLEVEL_VICE) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have to be at least Vice-Leader to guild broadcast.")
		return true
	end

	local players = getPlayersOnline()
	local message = "*Guild* " .. getCreatureName(cid) .. " [" .. getPlayerLevel(cid) .. "]: " .. param;
	for i, tid in ipairs(players) do
		if(getPlayerGuildId(tid) == playerGuild and cid ~= tid) then
			doPlayerSendTextMessage(tid, MESSAGE_STATUS_WARNING, message)
			doPlayerSendTextMessage(tid, MESSAGE_STATUS_CONSOLE_RED, message)
			exhaustion.set(cid, config.storage, config.exhaustionInSeconds)
		end
	end

	doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING, message)
	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, message)
	exhaustion.set(cid, config.storage, config.exhaustionInSeconds)
	return true
end
