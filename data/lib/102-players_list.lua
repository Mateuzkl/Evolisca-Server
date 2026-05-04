function doCreateList(storage, value)
	local all_players = getPlayersOnline()
	if(all_players == nil) then 
		return false
	end
	local players_list = {}
	for _, pid in ipairs(all_players) do
		if(isPlayer(pid) and (getCreatureStorage(pid, storage) == value)) then
			table.insert(players_list, pid)
		end
	end
	if(not players_list[1] or #players_list < 1) then
		return false
	end
	return players_list
end
