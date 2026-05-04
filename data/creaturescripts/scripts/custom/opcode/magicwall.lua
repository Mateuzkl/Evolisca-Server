local config = {
    currentMagicWallStorage = 318960,
    magicWallsListStorage = 318961,
    magicWalls = {
        {id = 1, itemId = 44674, name = "test wall 1"},
        {id = 2, itemId = 44782, name = "test wall 2"},
    }
}

local MAGICWALL_OP = 114
function doPlayerAddMagicWall(cid, magicWallId)
    local magicWallsList = nil
	if getPlayerStorageValue(cid, config.magicWallsList) == -1 then
		magicWallsList = {}
	else
		magicWallsList = json.decode(getPlayerStorageValue(cid, config.magicWallsList))
	end
    magicWallsList[#magicWallsList + 1] = magicWallId
    doPlayerSetStorageValue(cid, config.magicWallsList, json.encode(magicWallsList))
end

function getPlayerMagicWalls(cid)
	if getPlayerStorageValue(cid, config.magicWallsList) == -1 then
		return {}
	end
	local list = json.decode(getPlayerStorageValue(cid, config.magicWallsList))
	if #list > 0 then
		return list
	end
	return {}
end

function doPlayerSetCurrentMagicWall(cid, magicWallId)
    doPlayerSetStorageValue(cid, config.currentMagicWallStorage, magicWallId)
end
function getPlayerHasMagicWall(cid, magicWallId)
	if getPlayerStorageValue(cid, config.magicWallsList) == -1 then
		return false
	end
    local magicWallsList = json.decode(getPlayerStorageValue(cid, config.magicWallsList))
    for i = 1, #magicWallsList do
        if magicWallsList[i] == magicWallId then
            return true
        end
    end
    return false
end

function removePlayerMagicWall(cid, magicWallId)
	if getPlayerStorageValue(cid, config.magicWallsList) == -1 then
		return true
	end
    local magicWallsList = json.decode(getPlayerStorageValue(cid, config.magicWallsList))
    for _, i in pairs(magicWallsList) do
        if magicWallsList[i] == magicWallId then
            magicWallsList[i] = nil
			return true
        end
    end
    return false
end
    

function onExtendedOpcode(cid, opcode, buffer)
  if opcode == MAGICWALL_OP then
        local status, json_data =
          pcall(
          function()
            return json.decode(buffer)
          end
        )

        if not status then
          return false
        end

        local action = json_data.action
        local data = json_data.data

        if action == "change" then
            doPlayerSetCurrentMagicWall(cid, MAGICWALL_OP, data.magicwall) -- switch current magic wall with new one
        elseif action == "refresh" then --refresh sent magicwalls of player to client
            doSendPlayerExtendedOpcode(cid, MAGICWALL_OP, json.encode({action ="refresh", data = {currentMagicwallID = getPlayerStorageValue(cid, config.currentMagicWallStorage), magicwalls = getPlayerMagicWalls(cid)}}))
		elseif action == "add" then -- player buy magic wall (add to his list)
			doPlayerAddMagicWall(cid, data.magicWallId)
        end
    end
    return true
end