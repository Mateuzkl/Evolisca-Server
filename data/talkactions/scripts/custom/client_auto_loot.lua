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

function onSay(cid, words, param, channel)
	local params = string.explode(param, ",")
	local SLOTS_AUTOLOOT = 0
		if  getPlayerPremiumDays(cid) <= 0 and getPlayerStorageValue(cid, PlayerStorageKeys.auto_loot_extera_slots) <= 0 then
			SLOTS_AUTOLOOT = 5 
		elseif getPlayerPremiumDays(cid) <= 0 and getPlayerStorageValue(cid, PlayerStorageKeys.auto_loot_extera_slots) >= 1 then
			SLOTS_AUTOLOOT = 15 
		elseif getPlayerPremiumDays(cid) >= 1 and getPlayerStorageValue(cid, PlayerStorageKeys.auto_loot_extera_slots) <= 0 then
			SLOTS_AUTOLOOT = 10
		elseif getPlayerPremiumDays(cid) >= 1 and getPlayerStorageValue(cid, PlayerStorageKeys.auto_loot_extera_slots) >= 1 then
			SLOTS_AUTOLOOT = 20
		end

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
			
			if worth <= 0 and getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) >= SLOTS_AUTOLOOT then
            	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: You can't add more than "..SLOTS_AUTOLOOT.." slots.")
            	return true
		 	end
		 	
			table.insert(data, itemId)
			doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT, stringifyTable(data))
			if worth <= 0 then
			doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT_SLOTS, getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) + 1)
			 end
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: ".. p .. " has been added to your loot list.")
		local currentSlots = getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS)  
			doSendPlayerExtendedOpcode(cid,216, json.encode({action = "open", data = {itemsTable = getAutolootItems(cid), currentSlot = currentSlots, maxSlot = SLOTS_AUTOLOOT}}))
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
		local worth = getItemInfo(itemId).worth
		if worth <= 0 then
		doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT_SLOTS, getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) - 1)
	end
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: ".. p .. " has been removed from your loot list.")
		local currentSlots = getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS)  
			doSendPlayerExtendedOpcode(cid,216, json.encode({action = "open", data = {itemsTable = getAutolootItems(cid), currentSlot = currentSlots, maxSlot = SLOTS_AUTOLOOT}}))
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
			local currentSlots = getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS)  
			doSendPlayerExtendedOpcode(cid,216, json.encode({action = "open", data = {itemsTable = getAutolootItems(cid), currentSlot = currentSlots, maxSlot = SLOTS_AUTOLOOT}}))
		
		else
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: You do not have any items in your loot list.")
		end
		return true
	elseif params[1] == "clear" then
		doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT, stringifyTable({}))
		doCreatureSetStorage(cid, STORAGEVALUE_AUTOLOOT_SLOTS, 0) -- clear auto loot slots
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: Your loot list has been cleared.")
		local currentSlots = getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS)  
			doSendPlayerExtendedOpcode(cid,216, json.encode({action = "open", data = {itemsTable = getAutolootItems(cid), currentSlot = currentSlots, maxSlot = SLOTS_AUTOLOOT}}))
		return true
	end
	doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "[Auto Loot]: use !autoloot <add/remove/list/clear>,<item_name>.")
	return true
end
