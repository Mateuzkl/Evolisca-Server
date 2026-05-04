local config = {
	{name = "Infectanus", storage = GlobalStorageKeys.infectanus},
	{name = "Ward Barbarian", storage = GlobalStorageKeys.ward_barbarian},
	{name = "Ethershreck", storage = GlobalStorageKeys.ethershreck},
	{name = "Dracola", storage = GlobalStorageKeys.dracola},
	{name = "Ancient Fungus", storage = GlobalStorageKeys.ancient_fungus}
}

function onSay(cid, words, param)
	if isPlayer(cid) then
		local text = ''
		text = text .. '#### Bosses Checker ####\n'
		for i = 1, #config do
			local check_storage = getStorage(config[i].storage)
			local check_storage_timer = math.max(check_storage - os.time(), 0)
			local minutes = math.floor(check_storage_timer / 60)
			check_storage_timer = check_storage_timer - minutes * 60
			local seconds = check_storage_timer
			local time_msg = string.format("%d minute(s), %d second(s).", minutes, seconds)
			text = text .. '\n\n# '..config[i].name..' #\n\n' .. (check_storage > os.time() and 'Status: Killed.\nTime left: '..time_msg..'\n----------' or 'Status: Alive.\n---------')
		end
		doShowTextDialog(cid, 11754, text)
	end
	return true
end
