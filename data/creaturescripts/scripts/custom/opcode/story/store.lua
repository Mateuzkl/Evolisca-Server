function onExtendedOpcode(cid, opcode, buffer)
  if opcode == 52 then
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

    local itemsInfo = {
      {
       {name = "5 Premium Days", price = 100, image = "30days"},
       {name = "10 Premium Days", price = 180, image = "90days"},
       {name = "30 Premium Days", price = 500, image = "180days"},
       {name = "90 Premium Days", price = 1300, image = "360days"},
       {name = "360 Premium Days", new = true, price = 1800, image = "season"},
       {name = "30 Premium Days Scroll", new = true, itemid = 14758, price = 500}
     },

     {
       {name = "Exp Potion", itemid = 36077, price = 600, description = "your exp rate by 100 for 1 hour"},
       {name = "Loot Potion", itemid = 36078, price = 600, description = "your loot rate by 100 for 1 hour"},
       {name = "Global Exp Boost", price = 3000, image = "global_exp", locked = false, prem = true, description = "world 50 EXP rate bonus for 1 hour"},
       {name = "Global Loot Boost", price = 1800, image = "global_loot", locked = false, prem = true, description = "world 50 Loot rate bonus for 1 hour"},
       {name = "Global Monster's Chest Boost", price = 1800, image = "global_chests", locked = false, prem = true, description = "game world 25 Monster's Chest Find bonus for 1 hour"},
       {name = "Global Skulled Monsters Boost", price = 1800, image = "global_skulled_monsters", locked = false, prem = true, description = "world 25 Skulled Monsters Find bonus for 1 hour"}, 
       {name = "Global Buff Orbs Boost", price = 1800, image = "global_orbsOrEffects", locked = false, prem = true, description = "world 25 Buff Orbs Find bonus for 1 hour"}
     },

     {
       {name = "Rich Helmet", itemid = 35973, price = 750, description = "Arm: 9,max health: +2%,max mana: +2%"},
       {name = "Rich Armor", itemid = 35974, price = 750, description = "Arm: 110,critical hit chance: +3%,critical damage: +5%,club fighting: +2,sword fighting: +2,distance fighting: +2,protection physical: -4%,protection energy: +2%,protection ice: +2%"},
       {name = "Rich Legs", itemid = 35975, price = 750, description = "Arm: 45,attack speed: +3%,life leech amount: +2"},
       {name = "Rich Boots", itemid = 35976, price = 750, description = "Arm: 6,healing increase: +3%,protection physical: +1%,protection energy: +2%,protection fire: -2%,speed: +10"},
       {name = "Rich Shield", itemid = 35977, price = 750, description = "Def: 230,shielding: +2,protection physical: +3%,protection fire: -5%,protection ice: +4%"},
       {name = "Rich Spellbook", itemid = 14769, price = 750, description = "Def: 190,magic level: +3,max health: +2%,max mana: +2%"},
       {name = "Rich Amulet", itemid = 36013, price = 750, description = "MP +150/1sec,HP +150/1sec"},
       {name = "Rich Ring", itemid = 32621, price = 750, description = "MP +20/1sec,HP +20/1sec"},
       {name = "Rich Bag (ammo slot)", itemid = 34109,  price = 750, description = "protection energy: +2%,protection earth: +2%,protection fire: +2%,protection ice: +2%,protection holy: +2%,protection death: +2%"},
       {name = "Rich Sword", itemid = 35978, price = 750, description = "Atk: 215,Def: 55,critical hit chance: +4%,critical damage: +5%,attack speed: +10%,mana leech amount: +1%,\n Voc: knights."},
       {name = "Rich Wand", itemid = 35981, price = 750, description = "Atk: 250,critical hit chance: +3%,critical damage: +7%,attack speed: +6%,life leech amount: +1%, magic level: +1,\n Voc: sorcerers and druids."},
       {name = "Rich Crossbow", itemid = 36004, price = 750, description = "Atk: 235,critical hit chance: +5%,critical damage: +10%,attack speed: +10%,\n Voc: paladins."},
     },

     {
       {name = "Super Upgrade Stone", itemid = 36084, price = 30, description = "It can be used on your item to upgrade it with 10% extra success rate."},
       {name = "Remove Upgraded Stone", itemid = 36079, price = 40, description = "It can be used on your item to remove all of its upgrade levels and will give you upgrade stones equal to its upgrade levels."},
       {name = "Alchemist's Scepter", itemid = 36090, price = 800, description = "A single touch of this scepter can transmute items into pure gold with better price than default seller."},
       {name = "Stamina Refiller", itemid = 22120, price = 700, description = "Refilling your stamina time to 42h."},
       {name = "wings doll", itemid = 36329, price = 500, description = "Click on the doll, then you can redeem\none wings of the list.\n\nYou're gaining 1 talent point\nfor each wing redeem."},
       {name = "aura doll", itemid = 36325, price = 500, description = "Click on the doll, then you can redeem\none aura of the list.\n\nYou're gaining 1 talent point\nfor each aura redeem."},
       {name = "shader doll", itemid = 36304, price = 500, description = "Click on the doll, then you can redeem\none shader of the list.\n\nYou're gaining 1 talent point\nfor each shader redeem."},
       {name = "Addons Doll", itemid = 36093, price = 500, description = "Click on the doll, then you can redeem\none Outfit of the list.\n\nYou're gaining 1 talent point\nfor each Outfit redeem."},
       {name = "Mounts Doll", itemid = 31675, price = 500, description = "Click on the doll, then you can redeem\none Mount of the list.\n\nYou're gaining 1 talent point\nfor each Mount redeem."},
       {name = "TP Scroll", itemid = 6119, price = 350, description = "This scroll can teleport you to the temple."},
       {name = "Rename Trophy", itemid = 9538, price = 500, description = "This trophy gives you an advantage to change your character name."}
         },

         {
           {name = "Golden", outfitId = 1210, price = 4000},
           {name = "Rune Master", outfitId = 1384, price = 750},
           {name = "Conjurer", outfitId = 634, price = 500},
           {name = "Dragon Slayer", outfitId = 1288, price = 500}

         },

         {
           {name = "Void Watcherr", outfitId = 1389, mount = 179, price = 500},
           {name = "Rune Watcher", outfitId = 1390, mount = 180, price = 500},
           {name = "Rift Watcher", outfitId = 1391, mount = 181, price = 500},
           {name = "Ivory Fang", outfitId = 901, mount = 100, price = 500},
           {name = "Shadow Claw", outfitId = 902, mount = 101, price = 500},
           {name = "Snow Pelt", outfitId = 903, mount = 102, price = 500},
           {name = "Haze", outfitId = 1269, mount = 162, price = 500}
         },

       { 
           {name = "Demonic Skull Wings", outfitId = 1462, price = 750},
           {name = "Fires Embrace Wings", outfitId = 1448, price = 750},
           {name = "Enchanted Twig Wings", outfitId = 1472, price = 750}
         },
       }
       function GetWingsId()
        local ret = 0
        local setname = data.item
        if(setname == "LB Wings") then ret = 1 elseif(setname == "Elite LB Wings") then ret = 2
        elseif(setname == "Demonic Skull Wings") then ret = 3 elseif(setname == "Spotted Wings") then ret = 4 
        elseif(setname == "Fires Embrace Wings") then ret = 5 elseif(setname == "Smokey Clouds Wings") then ret = 6
        elseif(setname == "Skeletal Wings") then ret = 7 elseif(setname == "Archangel Wings") then ret = 8 
        elseif(setname == "Shadow Hands Wings") then ret = 9 elseif(setname == "Boned Dragon Wings") then ret = 10
        elseif(setname == "Feathered Wings") then ret = 11 elseif(setname == "ass") then ret = 12
        elseif(setname == "adt") then ret = 13 elseif(setname == "eed") then ret = 14
        elseif(setname == "erfv") then ret = 15 elseif(setname == "Charged Red Wings") then ret = 16
        elseif(setname == "Feather Tipped Fairy Wings") then ret = 17 elseif(setname == "Blood Horns Wings") then ret = 18  
        elseif(setname == "Enchanted Twig Wings") then ret = 19 
        end
        return ret
      end

local Global_Exp_Time = math.max(getStorage(GlobalStorageKeys.world_exp_storage) - os.time(), 0)
local Global_Loot_Time = math.max(getStorage(GlobalStorageKeys.world_loot_storage)- os.time(), 0)
local Global_Skulled_Time = math.max(getStorage(GlobalStorageKeys.skulled_monster_time)- os.time(), 0)
local Global_Box_Time = math.max(getStorage(GlobalStorageKeys.box_monster_time)- os.time(), 0)
local Global_Orb_Time = math.max(getStorage(GlobalStorageKeys.orb_monster_time)- os.time(), 0)


       function insertHistory(accountId, mode, description, amount)
        return db.query(string.format("INSERT INTO `store_history`(`account_id`, `mode`, `description`, `coin_amount`, `time`) VALUES (%s, %s, %s, %s, %s)", accountId, mode, db.escapeString(description), amount, os.time()))
      end

      function retrieveHistoryEntries(accountId)
        local entries = {}
        local resultId = db.storeQuery("SELECT * FROM `store_history` WHERE `account_id` = " .. accountId .. " ORDER BY `time` DESC LIMIT 50;")
        if resultId ~= false then
          repeat
            local entry = {
              mode = result.getDataInt(resultId, "mode"),
              description =result.getDataString (resultId, "description"),
              amount = result.getDataInt(resultId, "coin_amount"),
              date = os.date("%a %b %d %X", result.getDataInt(resultId, "time")),
            }
            table.insert(entries, entry)
          until not result.next(resultId)
          result.free(resultId)
        end
        return entries
      end

      function Getpremiumdaysamount()
        local ret = 0 
        local setname = data.item
        if(setname == "5 Premium Days") then ret = 5 elseif(setname == "10 Premium Days") then ret = 10 elseif(setname == "30 Premium Days") then ret = 30
        elseif(setname == "90 Premium Days") then ret = 90 elseif(setname == "360 Premium Days") then ret = 360
        end
        return ret
      end

      function GetOutfitId()
        local ret = 0
        local setname = data.item
        if(setname == "Retro Mage") then ret = 968 elseif(setname == "Retro Summoner") then ret = 29 elseif(setname == "Retro Warrior") then ret = 28
        elseif(setname == "Retro Knight") then ret = 970 elseif(setname == "Retro Hunter") then ret = 972 elseif(setname == "Golden") then ret = 27 elseif(setname == "Rascoohan") then ret = 26
        elseif(setname == "Rune Master") then ret = 32 elseif(setname == "Conjurer") then ret = 35 elseif(setname == "Chaos Acolyte") then ret = 46 elseif(setname == "Ranger") then ret = 48
        elseif(setname == "Death Herald") then ret = 47 elseif(setname == "Deepling") then ret = 41 elseif(setname == "Winter Warden") then ret = 38 elseif(setname == "Sea Dog") then ret = 36
        elseif(setname == "Dragon Slayer") then ret = 34 elseif(setname == "Revenant") then ret = 31
        elseif(setname == "Poltergeist") then ret = 30
        end
        return ret
      end

      function GetMountId()
        local ret = 0
        local setname = data.item
        if(setname == "Carpacosaurus") then ret = 45 elseif(setname == "Death Crawler") then ret = 46 elseif(setname == "Azudocus") then ret = 44
        elseif(setname == "Flamesteed") then ret = 47 elseif(setname == "Jade Lion") then ret = 48 elseif(setname == "Jade Pincer") then ret = 49
        elseif(setname == "Winter King") then ret = 52 elseif(setname == "Doombringer") then ret = 53 elseif(setname == "Tundra Rambler") then ret = 62
        elseif(setname == "Void Watcherr") then ret = 179 elseif(setname == "Rune Watcher") then ret = 181 elseif(setname == "Ivory Fang") then ret = 100
        elseif(setname == "Magic Carpet") then ret = 66 elseif(setname == "Floating Kashmir") then ret = 67 elseif(setname == "Sea Devil") then ret = 78
        elseif(setname == "Highland Yak") then ret = 63 elseif(setname == "Glacier Vagabond") then ret = 64 elseif(setname == "Flying Divan") then ret = 65  
        elseif(setname == "Shadow Claw") then ret = 101 elseif(setname == "Snow Pelt") then ret = 102 elseif(setname == "Haze") then ret = 162  
        end
        return ret
      end

      local premiumPoints = getPlayerPoints(cid)
      if action == "openStore" then
        doSendPlayerExtendedOpcode(cid,52, json.encode({action = "startUP", data = itemsInfo}))
        doSendPlayerExtendedOpcode(cid,52, json.encode({action = "updateCoins", data = premiumPoints}))
      end 

      if action == "buy" then
        if (getPlayerFreeCap(cid) < 100) then
          local message = "Please make sure that you have free capacity."
          doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
          return true
        end

        local x = getAllContainerFree(cid)
        if x < 1 then
          local message = "Please make sure that you have free slots."
          doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
          return true
        end

        if premiumPoints < data.price then
          local message = "You don't have this amount of coins."
          doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
          return true
        end

        if data.catId == 1 and string.find(data.item, "Scroll") then
          local items_id = getItemIdByName(data.item)
          local payment = premiumPoints - data.price
          setPlayerPoints(cid, payment)
          doPlayerAddItem(cid, items_id, 1)
          local message = "You have purchased "..data.item.." for "..data.price.." coins."
          doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))

        end
        if data.catId == 1 and getPlayerPremiumDays(cid) > 360 and not string.find(data.item, "Scroll") then
          local message = "You can't add more than 360 premium days to your account."
          doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
          return true
        end

        if data.catId == 5 and canPlayerWearOutfitId(cid,GetOutfitId(), 3) then
          local message = "You already have unlocked this outfit."
          doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
          return true
        end

        if data.catId == 6 and canPlayerRideMount(cid, GetMountId()) then
          local message = "You already have unlocked that mount."
          doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
          return true
        end

        local payment = premiumPoints - data.price
if data.catId == 1 and not string.find(data.item, "Scroll") then
    local payment = premiumPoints - data.price
    setPlayerPoints(cid, payment)
    doPlayerAddPremiumDays(cid, Getpremiumdaysamount())
    local message = "You have added "..data.item.." to your account."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
--************************************************
elseif data.catId == 2 then
  if string.find(data.item, "Global Exp Boost") then
      if Global_Exp_Time <= 0 then 
    Global_Exp_Time = 3600
  else
    Global_Exp_Time = Global_Exp_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.world_exp_storage, os.time() + Global_Exp_Time)

  local Global_Exp_Boost = {
    {
      id = 3,
      img = "global_exp",
      tooltip = "Global Exp Boost\nWe have increased your EXP Rate by 50%",
      isTimed = true,
      time = Global_Exp_Time
    }
  }

local players = getPlayersOnline()
    for _, pid in ipairs(players) do
  doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Exp_Boost}))
end
doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif string.find(data.item, "Global Loot Boost") then
   if Global_Loot_Time <= 0 then 
    Global_Loot_Time = 3600
  else
    Global_Loot_Time = Global_Loot_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.world_loot_storage, os.time() + Global_Loot_Time)

  local Global_Loot_Boost = {
    {
      id = 4,
      img = "global_loot",
      tooltip = "Global Loot Boost\nWe have been increased your Loot Drop Rate by 50%",
      isTimed = true,
      time = Global_Loot_Time
    }
  }

local players = getPlayersOnline()
    for _, pid in ipairs(players) do
  doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Loot_Boost}))
end
doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--********************************************************************************************
elseif string.find(data.item, "Global Skulled Monsters Boost") then
   if Global_Skulled_Time <= 0 then 
    Global_Skulled_Time = 3600
  else
    Global_Skulled_Time = Global_Skulled_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.skulled_monster_time, os.time() + Global_Skulled_Time)

  local Global_Skulled_Boost = {
    {
      id = 6,
      img = "global_skulled_monsters",
      tooltip = "Global Skulled Monsters Boost\nWe have been increased your Skulled Monsters Find Rate by 25%",
      isTimed = true,
      time = Global_Skulled_Time
    }
  }

local players = getPlayersOnline()
    for _, pid in ipairs(players) do
  doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Skulled_Boost}))
end
doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif string.find(data.item, "Global Monster's Chest Boost") then
   if Global_Box_Time <= 0 then 
    Global_Box_Time = 3600
  else
    Global_Box_Time = Global_Box_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.box_monster_time, os.time() + Global_Box_Time)

  local Global_Box_Boost = {
    {
      id = 5,
      img = "global_chests",
      tooltip = "Global Monster's Chest Boost\nWe have been increased your Monster's Chest Find Rate by 25%",
      isTimed = true,
      time = Global_Box_Time
    }
  }

local players = getPlayersOnline()
    for _, pid in ipairs(players) do
  doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Box_Boost}))
end
doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif string.find(data.item, "Global Buff Orbs Boost") then
   if Global_Orb_Time <= 0 then 
    Global_Orb_Time = 3600
  else
    Global_Orb_Time = Global_Orb_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.orb_monster_time, os.time() + Global_Orb_Time)

  local Global_Orb_Boost = {
    {
      id = 7,
      img = "global_orbsOrEffects",
      tooltip = "Global Buff Orbs Boost\nWe have been increased your Buff Orbs Find Rate by 25%",
      isTimed = true,
      time = Global_Orb_Time
    }
  }

local players = getPlayersOnline()
    for _, pid in ipairs(players) do
  doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Orb_Boost}))
end
doBroadcastMessage(""..getPlayerName(cid).." unlocked "..data.item.." for one hour.")
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
--*****************************************************************************
elseif not string.find(data.item, "Global") then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddItem(cid, items_id, 1)
  local message = "You have purchased "..data.item.." for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
end
--*******************************************************************
elseif data.catId == 3 or data.catId == 4 then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddItem(cid, items_id, 1)
  local message = "You have purchased "..data.item.." for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
--*******************************************************************
elseif data.catId == 5 then
    local payment = premiumPoints - data.price
    setPlayerPoints(cid, payment)
    doPlayerAddOutfitId(cid, GetOutfitId(), 3)
    addAttributePoint(cid)
    local message = "Congratulations! You have unlocked "..data.item.." Outfit."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************
elseif data.catId == 6 then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddMount(cid, GetMountId())
  addAttributePoint(cid)
  local message = "Congratulations! You have unlocked "..data.item.." mount."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
--******************************************************************
elseif data.catId == 7 then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddWings(cid, GetWingsId())
  addAttributePoint(cid)
  local message = "Congratulations! You have unlocked "..data.item.." wings."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
end
doSendPlayerExtendedOpcode(cid,52, json.encode({action = "updateCoins", data = payment}))
insertHistory(getPlayerAccountId(cid), 0,"Bought "..data.item..".", (data.price) * -1)
return true
end 
--**********************************************************************************************
--**********************************************************************************************
--**********************************************************************************************
if action =="gift" then
  local target = getPlayerGUIDByName(data.player, true)
  local pid = getPlayerByGUID(target)
  local payment = premiumPoints - data.price
  if pid == "" then
    local message = "We couldn't find that player."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if pid == cid then
    local message = "You cannot gift yourself."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if (not pid or (isPlayerGhost(pid) and getPlayerGhostAccess(pid) > getPlayerGhostAccess(cid))) then  
    local message = "We couldn't find that player."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))  
    return true  
  end

  if premiumPoints < data.price then
    local message = "You don't have this amount of coins."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Buying", message = message}}))
    return true
  end

  if data.catId == 1 and string.find(data.item, "Scroll") then
          local items_id = getItemIdByName(data.item)
          local payment = premiumPoints - data.price
          setPlayerPoints(cid, payment)
          doPlayerAddItem(pid, items_id, 1)
         local message = "You have purchased "..data.item.." to " .. getPlayerName(pid) .. " for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "" .. getPlayerName(cid) .. " purchased "..data.item.." to you."
  doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))

        end

  if data.catId == 1 and getPlayerPremiumDays(pid) > 360 then
    local message = "" .. getPlayerName(pid) .. " can't add more than 360 premium days to his account."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}})) 
    return true
  end

  if data.catId == 5 and canPlayerWearOutfitId(pid,GetOutfitId(), 3) then
    local message = "" .. getPlayerName(pid) .. " already have unlocked this outfit."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if data.catId == 6 and (canPlayerRideMount(pid, GetMountId())) then
    local message = "" .. getPlayerName(pid) .. " already have unlocked that mount."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    return true
  end

  if data.catId == 1 and not string.find(data.item, "Scroll") then
    local payment = premiumPoints - data.price
    setPlayerPoints(cid, payment)
    doPlayerAddPremiumDays(pid, Getpremiumdaysamount())
    local message = "You have added "..data.item.." to " .. getPlayerName(pid) .. " account."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
    local message = "" .. getPlayerName(cid) .. " added "..data.item.." to your account."
    doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--***************************************************************************
  elseif data.catId == 2 then
  if string.find(data.item, "Global") then
   local message = "You can't gift global boost."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  return true
end
 if not string.find(data.item, "Global") then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddItem(pid, items_id, 1)
  local message = "You have purchased "..data.item.." to " .. getPlayerName(pid) .. " for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "" .. getPlayerName(cid) .. " purchased "..data.item.." to you."
  doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
end
--************************************************
elseif data.catId == 3 or data.catId == 4 then
  local items_id = getItemIdByName(data.item)
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddItem(pid, items_id, 1)
  local message = "You have purchased "..data.item.." to " .. getPlayerName(pid) .. " for "..data.price.." coins."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "" .. getPlayerName(cid) .. " purchased "..data.item.." to you."
  doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--*******************************************************************
elseif data.catId == 5 then
  local payment = premiumPoints - data.price
  setPlayerPoints(pid, payment)
  doPlayerAddOutfitId(cid, GetOutfitId(), 3)
  local message = "you have unlocked "..data.item.." Outfit for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." outfit to you."
  doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
--******************************************************
elseif data.catId == 6 then
  local payment = premiumPoints - data.price
  setPlayerPoints(cid, payment)
  doPlayerAddMount(pid, GetMountId())
  local message = "You have unlocked "..data.item.." mount for "..data.price.." coins to " .. getPlayerName(pid) .. "."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
  local message = "Congratulations," .. getPlayerName(cid) .. " unlocked "..data.item.." mount to you."
  doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Gifting", message = message}}))
end
doSendPlayerExtendedOpcode(cid,52, json.encode({action = "updateCoins", data = payment}))
insertHistory(getPlayerAccountId(cid), 0,"Gifting  "..data.item.." from " .. getPlayerName(pid) .. ".", (data.price) * -1)
return true
end  
--*****************************************************************************************
--*****************************************************************************************
if action == "transfer" then
  local target = getPlayerGUIDByName(data.name, true)
  local pid = getPlayerByGUID(target)
  local balance =  tonumber(data.amount)

  if pid == "" then
    local message = "We couldn't find that player."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Transfering", message = message}}))
    return true
  end
  
  if pid == cid then
    local message = "You cannot transfer premium coins to yourself."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Transfering", message = message}}))
    return true
  end

  if balance <= 0 then
    local message = "Missing amount of premium coins."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Transfering", message = message}}))
    return true
  end


  if (not pid or (isPlayerGhost(pid) and getPlayerGhostAccess(pid) > getPlayerGhostAccess(cid))) then  
    local message = "We couldn't find that player."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Transfering", message = message}}))  
    return true  
  end

  if getPlayerAccountId(cid) == getPlayerAccountId(pid) then 
    local message = "You cannot transfer premium coins to a character in the same account."
    doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Transfering", message = message}})) 
    return true
  end

  local pointtrans = getPlayerPoints(pid)
  if premiumPoints < balance then
    local message = "You don't have this amount of coins."
    doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Transfering", message = message}})) 
    return true
  end

  local message = "You have transferred " .. balance .. " premium coin(s) to " .. getPlayerName(pid) .. " successfully."
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "message", data = {title = "Transfering", message = message}})) 
  local transpayment = premiumPoints - balance
  setPlayerPoints(cid, transpayment)
  pointtrans = (pointtrans+balance)
  setPlayerPoints(pid, pointtrans)
  local message = "Player (" .. getPlayerName(cid) .. ") transferred "..balance.." premium point(s) to you."
  doSendPlayerExtendedOpcode(pid,52, json.encode({action = "message", data = {title = "Transfering", message = message}}))
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "updateCoins", data = transpayment}))
  insertHistory(getPlayerAccountId(pid), 0, getPlayerName(cid) .. " transfered you this amount.", balance)
  insertHistory(getPlayerAccountId(cid), 0, "You transfered this amount to " .. getPlayerName(pid)..".", -1 * balance) -- negative
  return true
end

if action == "openHistory" then
  doSendPlayerExtendedOpcode(cid,52, json.encode({action = "historyUpdate", data = retrieveHistoryEntries(getPlayerAccountId(cid))}))
  print(data)
  return true
end

end
return true
end