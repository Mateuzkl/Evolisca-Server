function onSay(cid, words, param)
	local msg = ""
	local player = getPlayerByNameWildcard(param)
	local slots = { CONST_SLOT_HEAD, CONST_SLOT_NECKLACE, CONST_SLOT_BACKPACK, CONST_SLOT_ARMOR, CONST_SLOT_RIGHT, CONST_SLOT_LEFT, CONST_SLOT_LEGS, CONST_SLOT_FEET, CONST_SLOT_RING, CONST_SLOT_AMMO }
	local slotsNames = { "Head", "Amulet", "Backpack", "Armor", "Hand", "Hand", "Legs", "Boots", "Ring", "Ammu" }
		if isPlayer(player) == true then
			msg = param .. " got equipped:\n"
			for key, slot in pairs(slots) do
				local item = getPlayerSlotItem(player,slot)
				if (item ~= false and item.itemid > 0) then
					local itemDescription = getItemDescriptionsById(item.itemid)
					if(item.type > 1) then
						msg = msg .. slotsNames[key] .. " -> " .. item.type .. "x " .. itemDescription.plural .. "\n"
					else
						msg = msg .. slotsNames[key] .. " -> " .. getItemArticleById(item.itemid) .. " " .. getItemNameById(item.itemid) .. "\n"
					end
				end
			end
		else
			msg = "Player with name " .. param .. " is offline."
		end
	doPlayerSendTextMessage(cid, 21, msg )
	return true
end
