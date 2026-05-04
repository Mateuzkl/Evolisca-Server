STORAGEVALUE_AUTOLOOT = 54756
STORAGEVALUE_AUTOLOOT_SLOTS = 474746
SLOTS_AUTOLOOT_FREE_ACCOUNT = 5
SLOTS_AUTOLOOT_PREMIUM_ACCOUNT = 10
function stringifyTable(table)
	local str = "{"
	for i,v in ipairs(table) do
		str = str .. v
		if i ~= #table then
			str = str .. ","
		end
	end
	str = str .. "}"
	return str
end

function getPlayerAutoLootTable(cid)
	local data = getCreatureStorage(cid, STORAGEVALUE_AUTOLOOT)
	if not data or data == -1 then
		data = "{}"
	end

	data = loadstring("return " .. data)
	if not data then
		data = loadstring("return {}")
	end
	data = data()

	return data
end

function getAutolootItems(cid)
    local itemTable = {}
for _,v in ipairs(getPlayerAutoLootTable(cid)) do
      local name = getItemNameById(v)
      local serverID = tonumber(getItemInfo(v).clientId)
      if name and serverID > 0 then
        table.insert(itemTable, {serverID, name})
      end
    end
    return itemTable
end