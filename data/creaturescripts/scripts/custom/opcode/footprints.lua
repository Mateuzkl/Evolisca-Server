local config = {
    currentFootPrintStorage = 318947,
    footPrintsList = 318948,
    footPrints = {
        {effectId = 440, name = "Golden tooth"},
        {effectId = 521, name = "Golden"},
        {effectId = 500, name = "Blue"},
    }
}

local FOOTPRINT_OP = 109
function doPlayerAddFootPrint(cid, footPrintId)
    local footPrintsList = nil
	if getPlayerStorageValue(cid, config.footPrintsList) == -1 then
		footPrintsList = {}
	else
		footPrintsList = json.decode(getPlayerStorageValue(cid, config.footPrintsList))
	end
    footPrintsList[#footPrintsList + 1] = footPrintId
    doPlayerSetStorageValue(cid, config.footPrintsList, json.encode(footPrintsList))
end

function getPlayerFootPrints(cid)
	if getPlayerStorageValue(cid, config.footPrintsList) == -1 then
		return {}
	end
	local list = json.decode(getPlayerStorageValue(cid, config.footPrintsList))
	if #list > 0 then
		return list
	end
	return {}
end

function doPlayerSetCurrentFootPrint(cid, footPrintId)
    doPlayerSetStorageValue(cid, config.currentFootPrintStorage, footPrintId)
end
function getPlayerHasFootPrint(cid, footPrintId)
	if getPlayerStorageValue(cid, config.footPrintsList) == -1 then
		return false
	end
    local footPrintsList = json.decode(getPlayerStorageValue(cid, config.footPrintsList))
    for i = 1, #footPrintsList do
        if footPrintsList[i] == footPrintId then
            return true
        end
    end
    return false
end

function removePlayerFootPrint(cid, footPrintId)
	if getPlayerStorageValue(cid, config.footPrintsList) == -1 then
		return true
	end
    local footPrintsList = json.decode(getPlayerStorageValue(cid, config.footPrintsList))
    for _, i in pairs(footPrintsList) do
        if footPrintsList[i] == footPrintId then
            footPrintsList[i] = nil
			return true
        end
    end
    return false
end
    

function onExtendedOpcode(cid, opcode, buffer)
  if opcode == FOOTPRINT_OP then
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
        if action == "change" then
			local data = json_data.data
            doPlayerSetCurrentFootPrint(cid, data.footprint)
        elseif action == "refresh" then
            doSendPlayerExtendedOpcode(cid, FOOTPRINT_OP, json.encode({action ="refresh", data = {currentFootprintID = getPlayerStorageValue(cid, config.currentFootPrintStorage),footprints = getPlayerFootPrints(cid)}}))
        end
    end
    return true
end