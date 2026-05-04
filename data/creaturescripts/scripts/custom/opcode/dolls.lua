function onExtendedOpcode(cid, opcode, buffer)
  if opcode == 122 or opcode == 110 then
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

    local outfit_id = GetOutfitId(data.outfitName)
    local mount_id = GetMountId(data.outfitName)
    local wings_id = GetWingsId(data.outfitName)
    local aura_id = GetAurasId(data.outfitName)
    local shader_id = GetShaderId(data.outfitName)
    local birds_id = GetbirdsId(data.outfitName)


    if action == "Outfits" and canPlayerWearOutfitId(cid,outfit_id, 3) then
      local message = "You have already unlocked that outfit."
      doSendPlayerExtendedOpcode(cid,122, json.encode({action = "close", data = message}))
      return true
    end

    if action == "Retro" and canPlayerWearOutfitId(cid,outfit_id, 3) then
      local message = "You have already unlocked that outfit."
      doSendPlayerExtendedOpcode(cid,122, json.encode({action = "close", data = message}))
      return true
    end

    if action == "Mounts" and canPlayerRideMount(cid, mount_id) then
      local message = "You have already unlocked that mount."
      doSendPlayerExtendedOpcode(cid,122, json.encode({action = "close", data = message}))
      return true
    end


    if action == "Wings" and canPlayerWearWing(cid, wings_id) then
      local message = "You have already unlocked that wing."
      doSendPlayerExtendedOpcode(cid,122, json.encode({action = "close", data = message}))
      return true
    end

    if action == "Aura" and canPlayerWearAura(cid, aura_id) then
      local message = "You have already unlocked that aura."
      doSendPlayerExtendedOpcode(cid,122, json.encode({action = "close", data = message}))
      return true
    end

    if action == "Shader" and canPlayerWearShader(cid, shader_id) then
      local message = "You have already unlocked that shader."
      doSendPlayerExtendedOpcode(cid,122, json.encode({action = "close", data = message}))
      return true
    end

    if action == "Birds" and canPlayerWearBirds(cid, birds_id) then
      local message = "You have already unlocked that bird."
      doSendPlayerExtendedOpcode(cid,122, json.encode({action = "close", data = message}))
      return true
    end

    if action == "Outfitsreq" then
      local bufferData = json.decode(buffer)
    local outfitName = bufferData.data.name -- Extract the outfit name from the buffer
    local playerOutfitsTablereq = {}

    for k, data in ipairs(outfitTableNpc.outfits) do
        if data.name == outfitName then -- Only process if the outfit name matches the buffer name
        local outfit_id = GetOutfitId(data.name)
        if not canPlayerWearOutfitId(cid, outfit_id, 3) then
          local modifiedRequiredItems = {}

                -- Modify the required items for the specific outfit
                for i, reqItem in ipairs(data.requiredItems) do
                  local itemInfo = getItemInfo(reqItem[1])
                  if itemInfo then
                    local clientId = itemInfo.clientId
                    local item_name = itemInfo.name or "Unknown Item"
      --  print("Server-side: ", clientId, item_name) -- Debug output
      table.insert(modifiedRequiredItems, {clientId, reqItem[2], item_name})
    else
       -- print("Error: Could not retrieve info for item ID", reqItem[1]) -- Error handling
     end
   end

                -- Insert outfit data with modified requiredItems into playerOutfitsTablereq
                table.insert(playerOutfitsTablereq, {
                  name = data.name,
                  id = data.id,
                  requiredItems = modifiedRequiredItems
                })
              end
            end
          end

    -- Debug print to ensure data is correct before sending to client
    --print(json.encode({action = "requiredItems", data = playerOutfitsTablereq}))

    -- Send the filtered requiredItems data for the specific outfit
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "requiredItems", data = playerOutfitsTablereq}))
  end

  if action == "Mountsreq" then
    local bufferData = json.decode(buffer)
    local mountName = bufferData.data.name -- Extract the outfit name from the buffer
    local playerMountsTablereq = {}

    for k, data in ipairs(mountTableNpc.mounts) do
        if data.name == mountName then -- Only process if the outfit name matches the buffer name
        local mount_id = GetMountId(data.name)
        if not canPlayerRideMount(cid, mount_id) then
          local modifiedRequiredItems = {}

                -- Modify the required items for the specific outfit
                for i, reqItem in ipairs(data.requiredItems) do
                  local itemInfo = getItemInfo(reqItem[1])
                  if itemInfo then
                    local clientId = itemInfo.clientId
                    local item_name = itemInfo.name or "Unknown Item"
       -- print("Server-side: ", clientId, item_name) -- Debug output
       table.insert(modifiedRequiredItems, {clientId, reqItem[2], item_name})
     else
      --  print("Error: Could not retrieve info for item ID", reqItem[1]) -- Error handling
    end
  end

                -- Insert outfit data with modified requiredItems into playerMountsTablereq
                table.insert(playerMountsTablereq, {
                  name = data.name,
                  id = data.id,
                  requiredItems = modifiedRequiredItems
                })
              end
            end
          end

    -- Debug print to ensure data is correct before sending to client
  --  print(json.encode({action = "requiredItems", data = playerMountsTablereq}))

    -- Send the filtered requiredItems data for the specific outfit
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "requiredItems", data = playerMountsTablereq}))
  end

  if action == "Wingsreq" then
    local bufferData = json.decode(buffer)
    local wingName = bufferData.data.name -- Extract the outfit name from the buffer
    local playerWingsTablereq = {}

    for k, data in ipairs(wingsTableNpc) do
        if data.name == wingName then -- Only process if the outfit name matches the buffer name
        local wings_id = GetWingsId(data.name)
        if not canPlayerWearWing(cid, wings_id) then
          local modifiedRequiredItems = {}

                -- Modify the required items for the specific outfit
                for i, reqItem in ipairs(data.requiredItems) do
                  local itemInfo = getItemInfo(reqItem[1])
                  if itemInfo then
                    local clientId = itemInfo.clientId
                    local item_name = itemInfo.name or "Unknown Item"
       -- print("Server-side: ", clientId, item_name) -- Debug output
       table.insert(modifiedRequiredItems, {clientId, reqItem[2], item_name})
     else
      --  print("Error: Could not retrieve info for item ID", reqItem[1]) -- Error handling
    end
  end

                -- Insert outfit data with modified requiredItems into playerWingsTablereq
                table.insert(playerWingsTablereq, {
                  name = data.name,
                  id = data.id,
                  requiredItems = modifiedRequiredItems
                })
              end
            end
          end

    -- Debug print to ensure data is correct before sending to client
  --  print(json.encode({action = "requiredItems", data = playerWingsTablereq}))

    -- Send the filtered requiredItems data for the specific outfit
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "requiredItems", data = playerWingsTablereq}))
  end

  if action == "Aurareq" then
    local bufferData = json.decode(buffer)
    local auraName = bufferData.data.name -- Extract the outfit name from the buffer
    local playerAuraTablereq = {}

    for k, data in ipairs(auraTableNpc) do
        if data.name == auraName then -- Only process if the outfit name matches the buffer name
        local auras_id = GetAurasId(data.name)
        if not canPlayerWearAura(cid, auras_id) then
          local modifiedRequiredItems = {}

                -- Modify the required items for the specific outfit
                for i, reqItem in ipairs(data.requiredItems) do
                  local itemInfo = getItemInfo(reqItem[1])
                  if itemInfo then
                    local clientId = itemInfo.clientId
                    local item_name = itemInfo.name or "Unknown Item"
       -- print("Server-side: ", clientId, item_name) -- Debug output
       table.insert(modifiedRequiredItems, {clientId, reqItem[2], item_name})
     else
      --  print("Error: Could not retrieve info for item ID", reqItem[1]) -- Error handling
    end
  end

                -- Insert outfit data with modified requiredItems into playerAuraTablereq
                table.insert(playerAuraTablereq, {
                  name = data.name,
                  id = data.id,
                  requiredItems = modifiedRequiredItems
                })
              end
            end
          end

    -- Debug print to ensure data is correct before sending to client
  --  print(json.encode({action = "requiredItems", data = playerAuraTablereq}))

    -- Send the filtered requiredItems data for the specific outfit
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "requiredItems", data = playerAuraTablereq}))
  end

  if action == "Shaderreq" then
    local bufferData = json.decode(buffer)
    local shaderName = bufferData.data.name -- Extract the outfit name from the buffer
    local playerShaderTablereq = {}

    for k, data in ipairs(shaderTableNpc) do
        if data.name == shaderName then -- Only process if the outfit name matches the buffer name
        local shader_id = GetShaderId(data.name)
        if not canPlayerWearShader(cid, shader_id) then
          local modifiedRequiredItems = {}

                -- Modify the required items for the specific outfit
                for i, reqItem in ipairs(data.requiredItems) do
                  local itemInfo = getItemInfo(reqItem[1])
                  if itemInfo then
                    local clientId = itemInfo.clientId
                    local item_name = itemInfo.name or "Unknown Item"
       -- print("Server-side: ", clientId, item_name) -- Debug output
       table.insert(modifiedRequiredItems, {clientId, reqItem[2], item_name})
     else
      --  print("Error: Could not retrieve info for item ID", reqItem[1]) -- Error handling
    end
  end

                -- Insert outfit data with modified requiredItems into playerShaderTablereq
                table.insert(playerShaderTablereq, {
                  name = data.name,
                  id = data.id,
                  requiredItems = modifiedRequiredItems
                })
              end
            end
          end

    -- Debug print to ensure data is correct before sending to client
  --  print(json.encode({action = "requiredItems", data = playerShaderTablereq}))

    -- Send the filtered requiredItems data for the specific outfit
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "requiredItems", data = playerShaderTablereq}))
  end

  if action == "Birdsreq" then
    local bufferData = json.decode(buffer)
    local BirdsName = bufferData.data.name -- Extract the outfit name from the buffer
    local playerBirdsTablereq = {}

    for k, data in ipairs(birdsTableNpc) do
        if data.name == BirdsName then -- Only process if the outfit name matches the buffer name
        local birds_id = GetbirdsId(data.name)
        if not canPlayerWearBirds(cid, birds_id) then
          local modifiedRequiredItems = {}

                -- Modify the required items for the specific outfit
                for i, reqItem in ipairs(data.requiredItems) do
                  local itemInfo = getItemInfo(reqItem[1])
                  if itemInfo then
                    local clientId = itemInfo.clientId
                    local item_name = itemInfo.name or "Unknown Item"
       -- print("Server-side: ", clientId, item_name) -- Debug output
       table.insert(modifiedRequiredItems, {clientId, reqItem[2], item_name})
     else
      --  print("Error: Could not retrieve info for item ID", reqItem[1]) -- Error handling
    end
  end

                -- Insert outfit data with modified requiredItems into playerBirdsTablereq
                table.insert(playerBirdsTablereq, {
                  name = data.name,
                  id = data.id,
                  requiredItems = modifiedRequiredItems
                })
              end
            end
          end

    -- Debug print to ensure data is correct before sending to client
  --  print(json.encode({action = "requiredItems", data = playerBirdsTablereq}))

    -- Send the filtered requiredItems data for the specific outfit
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "requiredItems", data = playerBirdsTablereq}))
  end
 if action == "Outfits" then   
  local outfitName = data.outfitName
  local requiredItems = outfitsTable[outfitName] and outfitsTable[outfitName].requiredItems or nil

  if requiredItems then
    -- Check if the player has all required items
    local hasAllItems = true
    for i = 1, #requiredItems do
      if getPlayerItemCount(cid, requiredItems[i][1]) < requiredItems[i][2] then
        hasAllItems = false
        break
      end
    end
    print(outfitName)

    if hasAllItems then
      -- Unlock the outfit, add attribute point, and remove items
      doPlayerAddOutfitId(cid, outfit_id, 3)
      setPlayerStorageValue(cid, GetOutfitstorage(outfitName), 1)
      addAttributePoint(cid)
      for i = 1, #requiredItems do
        doPlayerRemoveItem(cid, requiredItems[i][1], requiredItems[i][2])
      end
      
      local successMessage = "You've successfully unlocked the " .. outfitName .. " outfit."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = successMessage}))
    else
      local errorMessage = "You don't have the required items."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
    end
  else
    -- If the outfitName is not found in the outfitsTable
    local errorMessage = "Outfit not found."
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
  end

  return true
end


if action == "Mounts" then
  local outfitName = data.outfitName
  local requiredItems = mountsTable[outfitName] and mountsTable[outfitName].requiredItems or nil

  if requiredItems then
    -- Check if the player has all the required items
    local hasAllItems = true
    for i = 1, #requiredItems do
      if getPlayerItemCount(cid, requiredItems[i][1]) < requiredItems[i][2] then
        hasAllItems = false
        break
      end
    end

    if hasAllItems then
      -- Unlock the mount, add attribute point, and remove items
      doPlayerAddMount(cid, mount_id)
      addAttributePoint(cid)
      for i = 1, #requiredItems do
        doPlayerRemoveItem(cid, requiredItems[i][1], requiredItems[i][2])
      end

      local successMessage = "You've successfully unlocked the " .. outfitName .. " mount."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = successMessage}))
    else
      local errorMessage = "You don't have the required items."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
    end
  else
    -- If the outfitName is not found in the mountsTable
    local errorMessage = "Mount not found."
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
  end

  return true
end


if action == "Wings" then
  local outfitName = data.outfitName
  local requiredItems = wingsTable[outfitName] and wingsTable[outfitName].requiredItems or nil

  if requiredItems then
    -- Check if the player has all required items
    local hasAllItems = true
    for i = 1, #requiredItems do
      if getPlayerItemCount(cid, requiredItems[i][1]) < requiredItems[i][2] then
        hasAllItems = false
        break
      end
    end

    if hasAllItems then
      -- Unlock the wings, add attribute point, and remove items
      doPlayerAddWings(cid, wings_id)
      addAttributePoint(cid)
      for i = 1, #requiredItems do
        doPlayerRemoveItem(cid, requiredItems[i][1], requiredItems[i][2])
      end

      local successMessage = "You've successfully unlocked the " .. outfitName .. " wing."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = successMessage}))
    else
      local errorMessage = "You don't have the required items."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
    end
  else
    -- If the outfitName is not found in the wingsTable
    local errorMessage = "Wing not found."
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
  end

  return true
end


if action == "Aura" then
  local outfitName = data.outfitName
  local requiredItems = auraTable[outfitName] and auraTable[outfitName].requiredItems or nil

  if requiredItems then
    -- Check if the player has all required items
    local hasAllItems = true
    for i = 1, #requiredItems do
      if getPlayerItemCount(cid, requiredItems[i][1]) < requiredItems[i][2] then
        hasAllItems = false
        break
      end
    end

    if hasAllItems then
      -- Unlock the aura, add attribute point, and remove items
      doPlayerAddAura(cid, aura_id)
      addAttributePoint(cid)
      for i = 1, #requiredItems do
        doPlayerRemoveItem(cid, requiredItems[i][1], requiredItems[i][2])
      end

      local successMessage = "You've successfully unlocked the " .. outfitName .. " aura."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = successMessage}))
    else
      local errorMessage = "You don't have the required items."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
    end
  else
    -- If the outfitName is not found in the auraTable
    local errorMessage = "Aura not found."
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
  end

  return true
end


if action == "Birds" then
  local outfitName = data.outfitName
  local requiredItems = birdsTable[outfitName] and birdsTable[outfitName].requiredItems or nil

  if requiredItems then
    -- Check if the player has all required items
    local hasAllItems = true
    for i = 1, #requiredItems do
      if getPlayerItemCount(cid, requiredItems[i][1]) < requiredItems[i][2] then
        hasAllItems = false
        break
      end
    end

    if hasAllItems then
      -- Unlock the bird, add attribute point, and remove items
      doPlayerAddBirds(cid, birds_id)
      addAttributePoint(cid)
      for i = 1, #requiredItems do
        doPlayerRemoveItem(cid, requiredItems[i][1], requiredItems[i][2])
      end

      local successMessage = "You've successfully unlocked the " .. outfitName .. " bird."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = successMessage}))
    else
      local errorMessage = "You don't have the required items."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
    end
  else
    -- If the outfitName is not found in the birdsTable
    local errorMessage = "Bird not found."
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
  end

  return true
end


if action == "Shader" then
  local outfitName = data.outfitName
  local requiredItems = shaderTable[outfitName] and shaderTable[outfitName].requiredItems or nil

  if requiredItems then
    -- Check if the player has all required items
    local hasAllItems = true
    for i = 1, #requiredItems do
      if getPlayerItemCount(cid, requiredItems[i][1]) < requiredItems[i][2] then
        hasAllItems = false
        break
      end
    end

    if hasAllItems then
      -- Unlock the shader, add attribute point, and remove items
      doPlayerAddShader(cid, shader_id)
      addAttributePoint(cid)
      for i = 1, #requiredItems do
        doPlayerRemoveItem(cid, requiredItems[i][1], requiredItems[i][2])
      end

      local successMessage = "You've successfully unlocked the " .. outfitName .. " shader."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = successMessage}))
    else
      local errorMessage = "You don't have the required items."
      doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
    end
  else
    -- If the outfitName is not found in the shaderTable
    local errorMessage = "Shader not found."
    doSendPlayerExtendedOpcode(cid, 122, json.encode({action = "close", data = errorMessage}))
  end

  return true
end

if action == "Magic Walls" then 
  if getPlayerStorageValue(cid, PlayerStorageKeys.magicwallbuystorecheck) >= 1 then
    local shader_storage = data.wallID
    setPlayerStorageValue(cid, PlayerStorageKeys.CurrentMagicWall, data.wallID) 
--    local boughtMessage = "You've successfully unlocked "..data.outfitName.." shader."
local name = getItemNameById(data.wallID)
doSendPlayerExtendedOpcode(cid,110, json.encode({action = "closeWindow", data = name})) 
end
return true
end

end
return true
end
