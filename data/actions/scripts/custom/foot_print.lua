local config = {
    currentFootPrintStorage = 318947,
    footPrintsList = 318948,
    footPrints = {
        {effectId = 440, name = "Golden tooth"},
        {effectId = 94, name = "Green tooth"},
    }
}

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

function onUse(cid, item, fromPosition, itemEx, toPosition)
	doPlayerAddFootPrint(cid, 440)
	doPlayerRemoveItem(cid, 43468, 1)
	return true
end