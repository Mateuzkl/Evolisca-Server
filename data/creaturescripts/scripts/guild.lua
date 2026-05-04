function onChannelJoin(cid, channelId, users)
	if(channelId == CHANNEL_GUILD) then
		local guildId = getPlayerGuildId(cid)
		if(guildId and guildId ~= 0) then
			local guildMotd = getGuildMotd(guildId)
			if(guildMotd and guildMotd ~= "") then
				addEvent(doPlayerSendChannelMessage, 150, cid, "", "Message of the Day: " .. guildMotd, TALKTYPE_CHANNEL_W, CHANNEL_GUILD)
			end
			--guild mates
			local ally = ""
			local all_players = getPlayersOnline()					
			for _, pid in ipairs(all_players) do
				if(getPlayerGuildId(pid) == guildId and pid ~= cid) then
					if(isAfk(pid)) then
						if(ally == "") then
							ally = getCreatureName(pid).."["..getPlayerLevel(pid).." "..getVocName(getPlayerVocation(pid)).."](AFK)"
						else
							ally = ally..", "..getCreatureName(pid).."["..getPlayerLevel(pid).." "..getVocName(getPlayerVocation(pid)).."](AFK)"
						end
					else
						if(ally == "") then
							ally = getCreatureName(pid).."["..getPlayerLevel(pid).." "..getVocName(getPlayerVocation(pid)).."]"
						else
							ally = ally..", "..getCreatureName(pid).."["..getPlayerLevel(pid).." "..getVocName(getPlayerVocation(pid)).."]"
						end
					end
				end
			end

			if(ally ~= "") then
				addEvent(doPlayerSendChannelMessage, 250, cid, "", "Guild member online: " .. ally, TALKTYPE_CHANNEL_W, CHANNEL_GUILD)
			end


			--enemies
			local tmp = db.getResult("SELECT `guild_id`,  `enemy_id`, `guild_kills`, `enemy_kills`, `frags` FROM `guild_wars` WHERE `status` = 1 and (`guild_id` = "..guildId.." or  `enemy_id` = "..guildId.. ");")
			local enemy_guild = 0
			if(tmp:getID() ~= -1) then
				if(tmp:getDataInt("guild_id") == guildId) then
					enemy_guild = tmp:getDataInt("enemy_id")
				else
					enemy_guild = tmp:getDataInt("guild_id")
				end
				local enemies = ""
				if(enemy_guild > 0) then
					local all_players = getPlayersOnline()					
					for _, pid in ipairs(all_players) do
						if(getPlayerGuildId(pid) == enemy_guild and not isAfk(pid)) then
							if(enemies == "") then
								enemies = getCreatureName(pid).."["..getPlayerLevel(pid).." "..getVocName(getPlayerVocation(pid)).."]"
							else
								enemies = enemies..", "..getCreatureName(pid).."["..getPlayerLevel(pid).." "..getVocName(getPlayerVocation(pid)).."]"
							end
						end
					end
				end
				tmp:free()
				if(enemies ~= "") then
					addEvent(doPlayerSendChannelMessage, 250, cid, "", "Enemies online: " .. enemies, TALKTYPE_CHANNEL_W, CHANNEL_GUILD)
				end
			end
			
		end
	end

	return true
end

function onChannelLeave(cid, channelId, users)
	if(channelId ~= CHANNEL_GUILD) then
		return true
	end

	for _, pid in users do
		doPlayerSendChannelMessage(pid, "", "Player " .. getCreatureName(cid) .. " has left the channel.", TALKTYPE_CHANNEL_HIGHLIGHT, CHANNEL_GUILD)
	end

	return true
end