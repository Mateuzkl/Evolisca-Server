local function doPayStar(cid, ammount)
	local amountFromBank = 0
	local starInv = getPlayerStarInventory(cid)
	if starInv + getPlayerStarBalance(cid) >= ammount then
		if doPlayerRemoveItem(cid, 40407, starInv) then
			amountFromBank = ammount - starInv
			if withdrawStarEx(cid, amountFromBank) then
				return true
			end
		end
	end
	return false
end

local function canPayStar(cid, amount)
	if getPlayerStarInventory(cid) + getPlayerStarBalance(cid) >= amount then
		return true
	end
end

 function onExtendedOpcode(cid, opcode, buffer)
  local Game_Opcode = 87
  if opcode == Game_Opcode then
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

    local Helmets = {
      {name = "mystic turban", itemid = 3574, price = {{40407, 2}}, stPrice = 2, description  = "Arm: 10\n protection holy +1%\n health: 50/1 sec\n mana: 50/1 sec\nIt can only be wielded properly by players of level 200 or higher."},
      {name = "mage's cap", itemid = 12599, price = {{40407, 7}}, stPrice = 7, description  = "Arm: 11\n max health amount: +2%\n max mana amount: +2%\nIt can only be wielded properly by players of level 320 or higher."},
      {name = "shroud of despair", itemid = 22757, price = {{40407, 15}}, stPrice = 15, description  = "Arm: 18\n magic level +2\n melee fighting +2\n distance fighting +2\n protection fire +3%\nIt can only be wielded properly by players of level 700 or higher."}
    }
--********************************************************************************************************
--********************************************************************************************************
local Armors = {
 {name = "witchhunter's coat", itemid = 7993, price = {{40407, 2}}, stPrice = 2, description  = "Arm: 100\n protection ice +2%\n death +2%\n max mana amount: +2%\nIt can only be wielded properly by players of level 150 or higher."},
 {name = "dwarven armor", itemid = 3397, price = {{40407, 3}}, stPrice = 3, description  = "Arm: 140\n shielding +3\n protection physical +2%\n mana drain +2%\n speed +10\n max health amount: +2%\nIt can only be wielded properly by players of level 220 or higher."},
 {name = "dark lord's cape", itemid = 8037, price = {{40407, 5}}, stPrice = 5, description  = "Arm: 150\n attack speed: +3%\n protection mana drain +2%\n death +3%\nIt can only be wielded properly by players of level 300 or higher."},
 {name = "ghost chestplate", itemid = 32628, price = {{40407, 10}}, stPrice = 10, description  = "Arm: 170\n life leech amount: +0.07%\n mana leech amount: +0.07%\n protection physical +4%\nIt can only be wielded properly by players of level 540 or higher."},
 {name = "depth lorica", itemid = 13994, price = {{40407, 13}}, stPrice = 13, description  = "Arm: 180\n shielding +3\n protection fire +3%\n mana drain +2%\n earth +3%\n holy +3%\n death +3%\n health: 100/1 sec\n mana: 200/1 sec\nIt can only be wielded properly by players of level 650 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Legs = {
 {name = "blue legs", itemid = 645, price = {{40407, 2}}, stPrice = 2, description  = "Arm: 30\n protection energy +3%\n health: 100/1 sec\n mana: 100/1 sec\nIt can only be wielded properly by players of level 220 or higher."},
 {name = "grasshopper legs", itemid = 14087, price = {{40407, 5}}, stPrice = 5, description  = "Arm: 60\n attack speed: +3%\n life leech amount: +0.07%\nIt can only be wielded properly by players of level 300 or higher."},
 {name = "ancestor legs", itemid = 35516, price = {{40407, 17}}, stPrice = 17, description  = "Arm: 100\n attack speed: +4%\n magic level +2\n melee fighting +2\n distance fighting +2\nIt can only be wielded properly by players of level 700 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Boots = {
 {name = "firewalker boots", itemid = 9018, price = {{40407, 2}}, stPrice = 2, description  = "Arm: 9\n magic level +1\n melee fighting +1\n distance fighting +1\n protection fire +10%\n speed +10\nIt can only be wielded properly by players of level 200 or higher."},
 {name = "golden boots", itemid = 3555, price = {{40407, 5}}, stPrice = 5, description  = "Arm: 10\n healing increase: +3%\n protection physical +1%\n energy +2%\n speed +20\nIt can only be wielded properly by players of level 300 or higher."},
 {name = "kraken boots", itemid = 31617, price = {{40407, 13}}, stPrice = 13, description  = "Arm: 13\n life leech amount: +0.03%\n mana leech amount: +0.03%\n speed +20\n health: 150/1 sec\n mana: 150/1 sec\nIt can only be wielded properly by players of level 580 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Shields = {
  {name = "blessed shield", itemid = 3423, price = {{40407, 2}}, stPrice = 2, description  = "Def: 180\n shielding +2\n protection holy +2%\n death +2%\nIt can only be wielded properly by players of level 200 or higher."},
  {name = "nightmare shield", itemid = 6390, price = {{40407, 5}}, stPrice = 5, description  = "Def: 230\n shielding +2\n protection physical +3%\n fire 5%\nIt can only be wielded properly by players of level 300 or higher."},
  {name = "necromancer shield", itemid = 6432, price = {{40407, 13}}, stPrice = 13, description  = "Def: 480\n extra weapon attack: +5\n shielding +2\n ice +3%\n death +5%\nIt can only be wielded properly by players of level 700 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Weapons = {
 {name = "relic sword", itemid = 7383, price = {{40407, 3}}, stPrice = 3, description  = "Atk: 60\n Def: 20\n It can only be wielded properly by knights of level 120 or higher."},
 {name = "sapphire hammer", itemid = 7437, price = {{40407, 3}}, stPrice = 3, description  = "Atk: 60\n Def: 20\n It can only be wielded properly by knights of level 120 or higher."},
 {name = "noble axe", itemid = 7456, price = {{40407, 3}}, stPrice = 3, description  = "Atk: 60\n Def: 20\n It can only be wielded properly by knights of level 120 or higher."},
 {name = "avenger", itemid = 6527, price = {{40407, 7}}, stPrice = 7, description  = "Atk: 85\n Def: 28\n melee fighting +2\nIt can only be wielded properly by knights of level 300 or higher."},
 {name = "impaler", itemid = 7435, price = {{40407, 7}}, stPrice = 7, description  = "Atk: 85\n Def: 28\n critical hit chance: +2%\nIt can only be wielded properly by knights of level 300 or higher."},
 {name = "chaos mace", itemid = 7427, price = {{40407, 7}}, stPrice = 7, description  = "Atk: 85\n Def: 28\n attack speed: +2%\nIt can only be wielded properly by knights of level 300 or higher."},
 {name = "shiny blade", itemid = 16175, price = {{40407, 10}}, stPrice = 10, description  = "Atk: 150\n Def: 40\n melee fighting +6\ndamage reduction: +1%\nIt can only be wielded properly by knights of level 600 or higher."},
 {name = "hellforged axe", itemid = 8096, price = {{40407, 10}}, stPrice = 10, description  = "Atk: 150\n Def: 40\n critical hit chance: +2%\n damage reduction: +1%\nIt can only be wielded properly by knights of level 600 or higher."},
 {name = "abyss hammer", itemid = 7414, price = {{40407, 10}}, stPrice = 10, description  = "Atk: 150\n Def: 40\n attack speed: +6%\n damage reduction: +1%\n melee fighting +1\nIt can only be wielded properly by knights of level 600 or higher."},
 {name = "shimmer wand", itemid = 12741, price = {{40407, 3}}, stPrice = 3, description  = "(Atk: 65\nIt can only be wielded properly by sorcerers and druids of level 120 or higher."},
 {name = "wand of defiance", itemid = 16096, price = {{40407, 7}}, stPrice = 7, description  = "Atk: 95\n magic level +2\nIt can only be wielded properly by sorcerers and druids of level 320 or higher."},
 {name = "blessed staff", itemid = 7429, price = {{40407, 10}}, stPrice = 10, description  = "Atk: 165\n critical hit chance:+2%\n attack speed: +5%\n magic level +5\nIt can only be wielded properly by sorcerers and druids of level 600 or higher."},
 {name = "modified crossbow", itemid = 8021, price = {{40407, 3}}, stPrice = 3, description  = "Atk: 70\nIt can only be wielded properly by paladins of level 120 or higher."},
 {name = "royal crossbow", itemid = 8023, price = {{40407, 7}}, stPrice = 7, description  = "Atk: 110\n distance fighting +4\nIt can only be wielded properly by paladins of level 300 or higher."},
 {name = "crystal crossbow", itemid = 16163, price = {{40407, 10}}, stPrice = 10, description  = "Atk: 180\n critical hit chance:+2%\n attack speed: +4%\n distance fighting +5\nIt can only be wielded properly by paladins of level 600 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Amulets = {
 {name = "starlight amulet", itemid = 3021, price = {{40407, 10}}, stPrice = 10, description  = "wand fighting +5\n melee fighting +5\n distance fighting +5\n prevent drop"},
 {name = "paw amulet", itemid = 3102, price = {{40407, 10}}, stPrice = 10, description  = "health: 250/1 sec\n mana: 250/1 sec\n prevent drop"}
}
--********************************************************************************************************
--********************************************************************************************************
local Ammo_Slots = {
  {name = "tuning fork (ammo slot)", itemid = 19204, price = {{40407, 6}}, stPrice = 6, description  = "extra weapon attack: +2\n magic level +3\n melee fighting +3\n distance fighting +3\nIt can only be wielded properly by players of level 200 or higher."},
  {name = "claw of 'The Noxious Spawn (ammo slot)", itemid = 9392, price = {{40407, 8}}, stPrice = 8, description  = "mana rune increase: +3%, healing rune increase: +3%.\nIt can only be wielded properly by players of level 350 or higher."},
  {name = "ornamented brooch (ammo slot)", itemid = 11468, price = {{40407, 10}}, stPrice = 10, description  = "damageincrease +2\nIt can only be wielded properly by players of level 450 or higher."},
  {name = "phoenix statue (ammo slot)", itemid = 4115, price = {{40407, 13}}, stPrice = 13, description  = "max health amount: +3%\nmax mana amount: +3%\nIt can only be wielded properly by players of level 600 or higher."},
  {name = "vampiric crest (ammo slot)", itemid = 9041, price = {{40407, 16}}, stPrice = 16, description  = "critical hit chance: +3%\n critical damage: +5%\nIt can only be wielded properly by players of level 800 or higher."},
  {name = "reduction doll (ammo slot)", itemid = 36096, price = {{40407, 25}}, stPrice = 25, description  = "damagereduction +2\nIt can only be wielded properly by knights of level 800 or higher."},
  {name = "lit moon mirror (ammo slot)", itemid = 25730, price = {{40407, 25}}, stPrice = 25, description  = "damageincrease +2\n mana rune increase: +3%\n critical hit chance: +2%\nIt can only be wielded properly by sorcerers and druids and paladins of level 800 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Rings = {
  {name = "vampire's signet ring", itemid = 18935, price = {{40407, 10}}, stPrice = 10, description  = "critical hit chance: +4%\n critical damage: +6%\n protection energy +3%\n earth +3%\n health: 150/1 sec\n mana: 150/1 sec\nIt can only be wielded properly by players of level 1300 or higher."},
  {name = "sweetheart ring", itemid = 21955, price = {{40407, 10}}, stPrice = 10, description  = "protection physical +3%\n max health amount: +3%\n max mana amount: +3%\n health: 300/1 sec\n mana: 300/1 sec\nIt can only be wielded properly by players of level 1300 or higher."},
  {name = "signet ring", itemid = 406, price = {{40407, 10}}, stPrice = 10, description  = "attack speed: +4%\n life leech amount: +0.07%\n mana leech amount: +2%\n wand fighting +3\n melee fighting +3\n distance fighting +3\n protection fire +3%\nIt can only be wielded properly by players of level 1300 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Backpacks = {
  {name = "feedbag", itemid = 21292, price = {{40407, 10}}, stPrice = 10, description  = "critical hit chance: +2%\n critical damage: +3%\nIt can only be wielded properly by players of level 200 or higher."},
  {name = "blossom bag", itemid = 25780, price = {{40407, 10}}, stPrice = 10, description  = "attack speed: +2%\nIt can only be wielded properly by players of level 300 or higher."},
  {name = "wolf backpack", itemid = 22084, price = {{40407, 10}}, stPrice = 10, description  = "life leech amount: +2%\n mana leech amount: +2%\n health: 150/1 sec\n mana: 150/1 sec\nIt can only be wielded properly by players of level 1000 or higher."},
  {name = "energetic backpack", itemid = 23525, price = {{40407, 10}}, stPrice = 10, description  = "attack speed: +4%\n extra weapon attack: +4\nIt can only be wielded properly by players of level 1000 or higher."},
  {name = "ghost backpack", itemid = 32620, price = {{40407, 10}}, stPrice = 10, description  = "critical hit chance: +4%\n critical damage: +6%\n wand fighting +2\n melee fighting +2\n distance fighting +2\nIt can only be wielded properly by players of level 1000 or higher."}
}
--********************************************************************************************************
--********************************************************************************************************
local Others = {
  --{name = "promotion emblem", itemid = 25980, price = {{40407, 20}}, stPrice = 20, description  = "It promotes you to first promotion\n[Getting promotion increase your health and mana regeneration and reduce your loss when you die]"},
  {name = "upgrade stone", itemid = 36081, price = {{40407, 15}}, stPrice = 15, description  = "can use it to upgrade your item, but it won't give you any additional success rate."},
  {name = "remove upgraded stone", itemid = 36079, price = {{40407, 80}}, stPrice = 80, description  = "Using this stone on your item will remove all of its upgrade levels and return upgrade stones equal to the number of levels removed."},
  {name = "infinity potion", itemid = 36228, price = {{2157, 100000000}}, gnPrice = 100, description  = "Drinking this increasing your experience rate by 10% for 300 killed creatures."},
 -- {name = "vial with a skull remove", itemid = 32584, price = {{40407, 60}}, stPrice = 60, description  = "This vial works only if you have a red or black skull and will also remove frags."},
  {name = "stamina refiller", itemid = 22120, price = {{40407, 35}}, stPrice = 35, description  = "These items will refill your stamina to its full capacity."},
  {name = "exp potion", itemid = 36077, price = {{40407, 50}}, stPrice = 50, description  = "Boost your experience rate by 25% for 1 hour."},
  {name = "loot potion", itemid = 36078, price = {{40407, 30}}, stPrice = 30, description  = "Boost your loot rate by 100% for 1 hour."},
  {name = "Soul Pearl", itemid = 14021, price = {{2157, 20000000}}, gnPrice = 20, description  = "+50 soul points."},
  {name = "pick", itemid = 3456, price = {{2157, 3000000}}, gnPrice = 3, description  = "Use this pick to can get the material from stones."},
  {name = "broom", itemid = 3454, price = {{2157, 2000000}}, gnPrice = 2, description  = "Can be used on dirt floor to collect brown powder."},
  {name = "energy topaz", itemid = 9057, price = {{2157, 1000000}}, gnPrice = 1, description  = "recharges might ring and ssa."}
}
--********************************************************************************************************
--********************************************************************************************************
local currencyInfo  = {
  getPlayerBalance(cid) + getPlayerMoney(cid),
  getPlayerItemCount(cid, 40407) + getPlayerStarBalance(cid)
}

if action == "openWindow" then
    if (exhaustion.check(cid, 17108)) then
		doPlayerPopupFYI(cid, "You will be able to use the game shop again in  "..exhaustion.get(cid, 17108).." seconds.")
		return true
   end
      exhaustion.set(cid, 17108, 2)
  doSendPlayerExtendedOpcode(cid,Game_Opcode, json.encode({action = "updateCurrency", data = currencyInfo}))
   doSendPlayerExtendedOpcode(cid,Game_Opcode, json.encode({action = "open"}))
end 

local actions = {
  {action = "Helmets", opcode = Game_Opcode, data = Helmets},
  {action = "Armors", opcode = Game_Opcode, data = Armors},
  {action = "Legs", opcode = Game_Opcode, data = Legs},
  {action = "Boots", opcode = Game_Opcode, data = Boots},
  {action = "Shields", opcode = Game_Opcode, data = Shields},
  {action = "Weapons", opcode = Game_Opcode, data = Weapons},
  {action = "Amulets", opcode = Game_Opcode, data = Amulets},
  {action = "Ammo Slots", opcode = Game_Opcode, data = Ammo_Slots},
  {action = "Rings", opcode = Game_Opcode, data = Rings},
  {action = "Backpacks", opcode = Game_Opcode, data = Backpacks},
  {action = "Others", opcode = Game_Opcode, data = Others}
}


for _, actionData in ipairs(actions) do
  if action == actionData.action then
    doSendPlayerExtendedOpcode(cid, actionData.opcode, json.encode({action = "getInfo", data = actionData.data}))
    break
  end
end

function GetcatName()
  local ret = ""
  local setname = data.cat
  if(setname == "Helmets") then ret = Helmets elseif(setname == "Armors") then ret = Armors elseif(setname == "Legs") then ret = Legs
  elseif(setname == "Boots") then ret = Boots elseif(setname == "Shields") then ret = Shields elseif(setname == "Weapons") then ret = Weapons
  elseif(setname == "Amulets") then ret = Amulets elseif(setname == "Ammo Slots") then ret = Ammo_Slots elseif(setname == "Rings") then ret = Rings
  elseif(setname == "Backpacks") then ret = Backpacks elseif(setname == "Others") then ret = Others
  end
  return ret
end

if action == "buy" then
  if(exhaustion.check(cid, PlayerStorageKeys.module_exhausted)) then
                    return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                end

exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 2)
  local itemToBuy = nil

  for _, item in pairs(GetcatName()) do
    if item.name == data.name then
      itemToBuy = item
      break
    end
  end
  local amt = 1
  if data.amount ~= nil then
	if type(data.amount) == 'number' then
		if data.amount > 0 then
			amt = data.amount
		end
	end
  end
  if not itemToBuy then
        -- Item not found in the tables table
        return false
      end
      local price = itemToBuy.price
      local gold_nugget = itemToBuy.gnPrice
      local star_coin = itemToBuy.stPrice

      
        if gold_nugget then
          if not(canPay(cid, price[1][2] * amt)) then
           doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"You don't have enough gold nuggets to buy this.")
           return true
         end
        elseif star_coin then
          if not canPayStar(cid, price[1][2] * amt) then
           doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"You don't have enough Star coins to buy this.")
           return true
        end
      end
      local player_bank_balance = getPlayerBalance(cid) + getPlayerMoney(cid)
      local currencyInfoCoins  = {
       player_bank_balance,
      ( getPlayerItemCount(cid, 40407)- (price[1][2] * amt)) + getPlayerStarBalance(cid)
     }
     local currencyInfoGn  = {
       player_bank_balance- (price[1][2] * amt),
       getPlayerItemCount(cid, 40407) + getPlayerStarBalance(cid)
     }

     if data.cat ~= "Outfits" or data.cat ~= "Mounts" then
  local items_id = getItemIdByName(data.name)
      if (getPlayerFreeCap(cid) < 100) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"Please make sure that you have free capacity")
        return true
      end

      local x = getAllContainerFree(cid)
      if  x < 1 then
         doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"Please make sure that you have free slots.")
        return true
    end

      if star_coin then

         if canPayStar(cid, price[1][2] * amt) then
        doPayStar(cid, price[1][2] * amt)
        doPlayerAddItem(cid, items_id, amt)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"You have purchased x".. data.amount .." "..data.name.." for "..price[1][2] * data.amount .." coins.")
        doSendPlayerExtendedOpcode(cid,Game_Opcode, json.encode({action = "updateCurrency", data = currencyInfoCoins}))
      end
      elseif gold_nugget then
        if(canPay(cid, price[1][2]* amt)) then
        doPay(cid,price[1][2] * amt)
        doPlayerAddItem(cid, items_id, amt)
         doSendPlayerExtendedOpcode(cid,Game_Opcode, json.encode({action = "updateCurrency", data = currencyInfoGn}))
      end
    end
    end
  end
end
return true
end