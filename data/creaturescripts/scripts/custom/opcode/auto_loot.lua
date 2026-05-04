function onExtendedOpcode(cid, opcode, buffer)
if opcode == 216 then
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


local currentSlots = getPlayerStorageValue(cid, STORAGEVALUE_AUTOLOOT_SLOTS) 

if action == "open" then 
  print(getAutolootItems(cid))
doSendPlayerExtendedOpcode(cid,216, json.encode({action = "open", data = {itemsTable = getAutolootItems(cid), currentSlot = currentSlots, maxSlot = SLOTS_AUTOLOOT}}))
return true
end
   return true
end 
   return true
end