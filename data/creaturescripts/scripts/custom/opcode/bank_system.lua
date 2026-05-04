function onExtendedOpcode(cid, opcode, buffer)
	if opcode == 60 then
		local json_status, json_data =
		pcall(
			function()
				return json.decode(buffer)
			end
			)
		if not json_status then
			print("SHOP json error: " .. json_data)
			return false
		end

		local action = json_data["action"]
		local data = json_data["data"]
		if not action or not data then
			return false
		end
		if action == "openBank" then
			local bankBalance = getPlayerBalance(cid)
			local inventoryGold = getPlayerMoney(cid)
			local starBalance = getPlayerStarBalance(cid)
			local starInventory = getPlayerStarInventory(cid)
			doSendPlayerExtendedOpcode(cid,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
		end

		if action == "deposit" then
			local amounte = tonumber(data[2])
			local currency = data[1]
			if (not isValidMoney(amounte)) then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Please enter the amount of money you wish to deposit.")
				return true
			end 
			
			if type(amounte) ~= "number" then
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid value.")
				return true
			end

			if amounte <= 0 then
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Check if the new value is greater than 0.")
				amounte = 0
				return true
			end
			if amounte ~= math.floor(amounte) then
				amounte = math.floor(amounte)
			end
			if currency == "gold" then
				if getPlayerMoney(cid) < amounte then
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough money.")
				else
					doPlayerDepositMoney(cid, amounte)
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added "..amounte.." gold coin(s) to your bank balance. Your bank balance is "..getPlayerBalance(cid).." gold coin(s).")
					local bankBalance = getPlayerBalance(cid)
					local inventoryGold = getPlayerMoney(cid)
					local starBalance = getPlayerStarBalance(cid)
					local starInventory = getPlayerStarInventory(cid)
					doSendPlayerExtendedOpcode(cid,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
				end
			elseif currency == "star" then
				if getPlayerStarInventory(cid) < amounte then
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough star coins.")
				else
					if depositStar(cid, amounte) ~= false then
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added "..amounte.." star coin(s) to your bank balance. Your bank balance is "..getPlayerStarBalance(cid).." star coin(s).")
						local bankBalance = getPlayerBalance(cid)
						local inventoryGold = getPlayerMoney(cid)
						local starBalance = getPlayerStarBalance(cid)
						local starInventory = getPlayerStarInventory(cid)
						doSendPlayerExtendedOpcode(cid,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
					end
				end
			
			end
		end
		if action == "withdraw" then 
			local currency = data[1]
			local amounte = tonumber(data[2])
			if (not isValidMoney(amounte)) then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the amount you want to withdraw.")
				return true
			end 

			if type(amounte) ~= "number" then
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid value.")
				return true
			end

			if amounte <= 0 then
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Check if the new value is greater than 0.")
				amounte = 0
				return true
			end
			if amounte ~= math.floor(amounte) then
				amounte = math.floor(amounte)
			end
			if currency == "gold" then
				if getPlayerBalance(cid) < amounte then
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough money to withdraw. Your bank balance is "..getPlayerBalance(cid).." gold coin(s).")
					return true
				else
					if (doPlayerWithdrawMoney(cid, amounte)) then
						local bankBalance = getPlayerBalance(cid) - amounte
						if bankBalance < 1 then
							bankBalance = 0
						end
						local inventoryGold = getPlayerMoney(cid)
							local starBalance = getPlayerStarBalance(cid)
							local starInventory = getPlayerStarInventory(cid)
							doSendPlayerExtendedOpcode(cid,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have withdrawn "..amounte.." gold coin(s). Your bank balance is "..getPlayerBalance(cid).." gold coin(s).")
					end
				end
			elseif currency == "star" then
				if getPlayerStarBalance(cid) < amounte then
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough star to withdraw. Your bank balance is "..getPlayerStarBalance(cid).." star coin(s).")
					return true
				else
					if (withdrawStar(cid, amounte)) then
						local starBalance = getPlayerStarBalance(cid)
						local inventoryGold = getPlayerMoney(cid)
						local bankBalance = getPlayerBalance(cid)
							local starInventory = getPlayerStarInventory(cid)
							doSendPlayerExtendedOpcode(cid,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have withdrawn "..amounte.." star coin(s). Your bank balance is "..getPlayerStarBalance(cid).." star coin(s).")
					end
				end
			end
		end

		if action == "transfer" then
			local name = data[2]
			local amount  = tonumber(data[3])
			local currency = data[1]
			if (t == "") then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the amount you want to transfer.")
				return true
			end
			if (not isValidMoney(amount)) then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must enter the amount you want to transfer.")
				return true
			end

			if type(amount) ~= "number" then
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid value.")
				return true
			end

			if amount <= 0 then
				doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Check if the new value is greater than 0.")
				amount = 0
				return true
			end
			if amount ~= math.floor(amount) then
				amount = math.floor(amount)
			end
			amount = math.abs(amount)
			if currency == "gold" then
				if amount <= getPlayerBalance(cid) then
					if playerExists(name) then
						doPlayerTransferMoneyTo(cid, name, amount)
						local bankBalance = getPlayerBalance(cid)
						local inventoryGold = getPlayerMoney(cid)
						local starBalance = getPlayerStarBalance(cid)
						local starInventory = getPlayerStarInventory(cid)
						doSendPlayerExtendedOpcode(cid,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have transferred " .. amount .. " gold coin(s) to " .. name .. ". Your bank balance is " .. getPlayerBalance(cid) .. " gold coin(s).")
						local target = getPlayerByNameWildcard(name)
						if (target) then
							local bankBalance = getPlayerBalance(target)
							local inventoryGold = getPlayerMoney(target)
							local starBalance = getPlayerStarBalance(target)
							local starInventory = getPlayerStarInventory(target)
							doSendPlayerExtendedOpcode(target,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
							doPlayerSendTextMessage(target, MESSAGE_EVENT_ADVANCE, "You received " .. amount .. " gold coin(s) from " .. getCreatureName(cid) .. ". Your bank balance is " .. getPlayerBalance(target) .. " gold coin(s).")
						end
					else
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Player does not exist.")
					end
				else
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough money. Your bank balance is " .. getPlayerBalance(cid) .. " gold coin(s).")
				end
			elseif currency =="star" then
				if amount <= getPlayerStarBalance(cid) then
					if playerExists(name) then
						doPlayerTransferStarTo(cid, name, amount)
						local bankBalance = getPlayerBalance(cid)
						local inventoryGold = getPlayerMoney(cid)
						local starBalance = getPlayerStarBalance(cid)
						local starInventory = getPlayerStarInventory(cid)
						doSendPlayerExtendedOpcode(cid,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have transferred " .. amount .. " star coin(s) to " .. name .. ". Your bank balance is " .. getPlayerStarBalance(cid) .. " star coin(s).")
						local target = getPlayerByNameWildcard(name)
						if (target) then
							local bankBalance = getPlayerBalance(target)
							local inventoryGold = getPlayerMoney(target)
							local starBalance = getPlayerStarBalance(target)
							local starInventory = getPlayerStarInventory(target)
							doSendPlayerExtendedOpcode(target,60, json.encode({action = "open", data = {inventoryGold, bankBalance, starBalance, starInventory}}))
							doPlayerSendTextMessage(target, MESSAGE_EVENT_ADVANCE, "You received " .. amount .. " star coin(s) from " .. getCreatureName(cid) .. ". Your bank balance is " .. getPlayerStarBalance(target) .. " star coin(s).")
						end
					else
						doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Player does not exist.")
					end
				else
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have star coins. Your bank balance is " .. getPlayerStarBalance(cid) .. " star coin(s).")
				end
			end
		end
	end

	return true
end
