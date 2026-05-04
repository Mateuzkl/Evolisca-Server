local function GetOutfitstorage(retroName)
  local ret = 0
  local setname = retroName
  if(setname == "Retro Mage") then ret = 19632 elseif(setname == "Retro Summoner") then ret = 19635 
  elseif(setname == "Retro Warrior") then ret = 19636 elseif(setname == "Retro Knight") then ret = 19633 
  elseif(setname == "Retro Hunter") then ret = 19631 elseif(setname == "Retro Citizen") then ret = 19630 
  elseif(setname == "Retro Noble") then ret = 19634
  end
  return ret
end


function onExtendedOpcode(cid, opcode, buffer)
  if opcode == 164 then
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
    local birds_id = GetbirdsId(data.outfitName)
    local wings_id = GetWingsId(data.outfitName)
    local aura_id = GetAurasId(data.outfitName)
    local shader_id = GetShaderId(data.outfitName)


if action == "Outfits" and canPlayerWearOutfitId(cid,outfit_id, 3) then
    local message = "You have already unlocked that outfit."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = message}))
    return true
  end

  if action == "Retro" and canPlayerWearOutfitId(cid,outfit_id, 3) then
    local message = "You have already unlocked that outfit."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = message}))
    return true
  end

  if action == "Mounts" and canPlayerRideMount(cid, mount_id) then
    local message = "You have already unlocked that mount."
   doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = message}))
    return true
  end

  if action == "Birds" and canPlayerWearBirds(cid, birds_id) then
    local message = "You have already unlocked that bird."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = message}))
    return true
  end

  if action == "Wings" and canPlayerWearWing(cid, wings_id) then
    local message = "You have already unlocked that wing."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = message}))
    return true
  end

  if action == "Aura" and canPlayerWearAura(cid, aura_id) then
    local message = "You have already unlocked that aura."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = message}))
    return true
  end

  if action == "Shader" and canPlayerWearShader(cid, shader_id) then
    local message = "You have already unlocked that shader."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = message}))
    return true
  end


    if action == "Outfits" then   
    if(getPlayerItemCount(cid, 41060) >= 1) then
     doPlayerAddOutfitId(cid, outfit_id, 3)
     addAttributePoint(cid)
     doPlayerRemoveItem(cid, 41060, 1)   
     local boughtMessage = "You've successfully unlocked "..data.outfitName.." outfit."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage})) 
   else
     local boughtMessage = "You don't have Outfit doll."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage}))
   end
    return true
  end

   if action == "Retro" then   
    if(getPlayerItemCount(cid, 28308) >= 1) then
     doPlayerAddOutfitId(cid, outfit_id, 3)
     addAttributePoint(cid)
     doPlayerRemoveItem(cid, 28308, 1)  
     setPlayerStorageValue(cid, GetOutfitstorage(data.outfitName), 1)
     local boughtMessage = "You've successfully unlocked "..data.outfitName.." outfit."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage})) 
   else
     local boughtMessage = "You don't have retro outfits doll."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage}))
   end
    return true
  end

   if action == "Mounts" then 
    if(getPlayerItemCount(cid, 42139) >= 1) then
     doPlayerAddMount(cid, mount_id)
     addAttributePoint(cid)
     doPlayerRemoveItem(cid, 42139, 1)  
     local boughtMessage = "You've successfully unlocked "..data.outfitName.." mount."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage})) 
      else
     local boughtMessage = "You don't have mount doll."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage}))
   end
  return true
  end

   if action == "Wings" then 
    if(getPlayerItemCount(cid, 41298) >= 1) then
    doPlayerAddWings(cid, wings_id)
    addAttributePoint(cid)
    doPlayerRemoveItem(cid, 41298, 1)  
    local boughtMessage = "You've successfully unlocked "..data.outfitName.." wings."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage})) 
    else
     local boughtMessage = "You don't have wings doll."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage}))
  end
 return true
  end

  if action == "Aura" then 
    if(getPlayerItemCount(cid, 41294) >= 1) then
    doPlayerAddAura(cid, aura_id)
    addAttributePoint(cid)
    doPlayerRemoveItem(cid, 41294, 1)  
    local boughtMessage = "You've successfully unlocked "..data.outfitName.." aura."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage})) 
     else
     local boughtMessage = "You don't have aura doll."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage}))
  end
 return true
  end

  if action == "Shader" then 
    if(getPlayerItemCount(cid, 41272) >= 1) then
    doPlayerAddShader(cid, shader_id)
    addAttributePoint(cid)
    doPlayerRemoveItem(cid, 41272, 1)  
    local boughtMessage = "You've successfully unlocked "..data.outfitName.." shader."
    doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage})) 
    else
     local boughtMessage = "You don't have shader doll."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage}))
  end
 return true
  end

  if action == "Birds" then 
    if(getPlayerItemCount(cid, 36510) >= 1) then
    doPlayerAddBirds(cid, birds_id)
     addAttributePoint(cid)
     doPlayerRemoveItem(cid, 36510, 1)  
     local boughtMessage = "You've successfully unlocked "..data.outfitName.." bird."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage})) 
     else
     local boughtMessage = "You don't have bird doll."
     doSendPlayerExtendedOpcode(cid,164, json.encode({action = "close", data = boughtMessage}))
   end
  return true
  end

end
  return true
end
