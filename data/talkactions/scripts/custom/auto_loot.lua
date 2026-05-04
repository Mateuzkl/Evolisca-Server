function onSay(cid, words, param, channel)
	local params = string.explode(param, ",")
	if params[1] == "add" then
		if #params < 2 then
			return true
		end
		for i = 2, #params do
			local p = getItemNameById(params[i])
			local itemId = getItemIdByName(p)
			if not itemId then
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: There is no such item.")
				return true
			end
			local data = getPlayerAutoLootTable(cid)
			if table.contains(data, itemId) then
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: This item is on your loot list already.")
				return true
			end
			local worth = getItemInfo(itemId).worth
			
			if getPlayerPremiumDays(cid) <= 0 and worth <= 0 and getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) >= SLOTS_AUTOLOOT_FREE_ACCOUNT then
            	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: You can't add more than "..SLOTS_AUTOLOOT_FREE_ACCOUNT.." slots.")
            	return true
		 	end
		 	if getPlayerPremiumDays(cid) >= 1 and worth <= 0 and getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) >= SLOTS_AUTOLOOT_PREMIUM_ACCOUNT then
            	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: You can't add more than "..SLOTS_AUTOLOOT_PREMIUM_ACCOUNT.." slots.")
            	return true
		 	end
			table.insert(data, itemId)
			doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT, stringifyTable(data))
			if worth <= 0 then
			doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT_SLOTS, getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) + 1)
			 end
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: ".. p .. " has been added to your loot list.")
		end
		return true
	elseif params[1] == "remove" then
		if not params[2] then
			return true
		end
		local p = getItemNameById(params[2])
		local itemId = getItemIdByName(p)
		if not itemId then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: There is no such item.")
			return true
		end
		local data = getPlayerAutoLootTable(cid)
		if not table.contains(data, itemId) then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: This item is not on your loot list.")
			return true
		end
		local i = 0
		for j,v in ipairs(data) do
			if v == itemId then
				i = j
				break
			end
		end
		if i > 0 then
			table.remove(data, i)
		end
		doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT, stringifyTable(data))
		doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT_SLOTS, getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) - 1)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: ".. p .. " has been removed from your loot list.")
		return true
	elseif params[1] == "list" then
		local itemsstr = ""
		for _,v in ipairs(getPlayerAutoLootTable(cid)) do
			local name = getItemNameById(v)
			if name then
				itemsstr = itemsstr .. "\n- " .. name
			end
		end
		if itemsstr:len() > 0 then
			doShowTextDialog(cid, 2365, "## Your loot list:\n " .. itemsstr)
		else
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: You do not have any items in your loot list.")
		end
		return true
	elseif params[1] == "clear" then
		doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT, stringifyTable({}))
		doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT_SLOTS, 0) -- clear auto loot slots
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: Your loot list has been cleared.")
		return true
	end
	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: use !autoloot <add/remove/list/clear>,<item_name>.")
	return true
end
