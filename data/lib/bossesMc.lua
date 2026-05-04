playersIpsBosses = {}

setmetatable(playersIpsBosses, {
    __index = function(table, key)
        table[key] = {}
        return table[key]
    end
})

function table.find(tbl, value)
    for index, val in pairs(tbl) do
        if val == value then
            return index -- Return the index/key where the value is found
        end
    end
    return nil -- Return nil if the value is not found
end

function clearIps(name)
	playersIpBosses[name] = {}
end

function addInListIp(cid, name, ip, xPos)
    playersIpsBosses[name][ip] = true
    setPlayerStorageValue(cid, PlayerStorageKeys.bossInside, xPos)
    return true
end

function canPlayerEnterBossRoom(cid, name, ip)
    return true
end

function getUniquePlayers(players)
	local uniquePlayers = {}
	local ips = {}
	for i = 1, #players do
		local cid = players[i]
		local ip = getPlayerIp(cid)
		if not table.find(ips, ip) then
			table.insert(ips, ip)
			table.insert(uniquePlayers, cid)
		end
	end
	return uniquePlayers
end

function removeIpFromBossList(cid, ip, index)
    if playersIpsBosses[index] and playersIpsBosses[index][ip] then
        playersIpsBosses[index][ip] = nil
        playersIpsBosses[index] = nil
        if next(playersIpsBosses[index]) == nil then
            playersIpsBosses[index] = nil
        end
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.bossInside, -1)
end

