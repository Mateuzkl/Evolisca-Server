function getitemshead(cid)
   local items_head = 0
   if getPlayerSlotItem(cid, CONST_SLOT_HEAD).uid > 0 then
      items_head = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_HEAD).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_HEAD).uid == 0 then
      items_head = nil
   end
   return items_head
end


function getitemsarmor(cid)
   local items_armor = 0
   if getPlayerSlotItem(cid, CONST_SLOT_ARMOR).uid > 0 then
      items_armor = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_ARMOR).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_ARMOR).uid == 0 then
      items_armor = nil
   end
   return items_armor
end


function getitemslegs(cid)
   local items_legs = 0
   if getPlayerSlotItem(cid, CONST_SLOT_LEGS).uid > 0 then
      items_legs = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_LEGS).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_LEGS).uid == 0 then
      items_legs = nil
   end
   return items_legs
end


function getitemsfeet(cid)
   local items_feet = 0
   if getPlayerSlotItem(cid, CONST_SLOT_FEET).uid > 0 then
      items_feet = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_FEET).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_FEET).uid == 0 then
      items_feet = nil
   end
   return items_feet
end


function getitemsright(cid)
   local items_right = 0
   if getPlayerSlotItem(cid, CONST_SLOT_RIGHT).uid > 0 then
      items_right = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_RIGHT).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_RIGHT).uid == 0 then
      items_right = nil
   end
   return items_right
end

function getitemsleft(cid)
   local items_left = 0
   if getPlayerSlotItem(cid, CONST_SLOT_LEFT).uid > 0 then
      items_left = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_LEFT).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_LEFT).uid == 0 then
      items_left = nil
   end
   return items_left
end

function getitemsamulet(cid)
   local items_amulet = 0
   if getPlayerSlotItem(cid, CONST_SLOT_NECKLACE).uid > 0 then
      items_amulet = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_NECKLACE).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_NECKLACE).uid == 0 then
      items_amulet = nil
   end
   return items_amulet
end

function getitemsring(cid)
   local items_ring = 0
   if getPlayerSlotItem(cid, CONST_SLOT_RING).uid > 0 then
      items_ring = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_RING).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_RING).uid == 0 then
      items_ring = nil
   end
   return items_ring
end

function getitemsbackback(cid)
   local items_backpack = 0
   if getPlayerSlotItem(cid, CONST_SLOT_BACKPACK).uid > 0 then
      items_backpack = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_BACKPACK).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_BACKPACK).uid == 0 then
      items_backpack = nil
   end
   return items_backpack
end

function getitemsammo(cid)
   local items_ammo = 0
   if getPlayerSlotItem(cid, CONST_SLOT_AMMO).uid > 0 then
      items_ammo = tonumber(getItemInfo(getPlayerSlotItem(cid, CONST_SLOT_AMMO).itemid).clientId)
   end
   if getPlayerSlotItem(cid, CONST_SLOT_AMMO).uid == 0 then
      items_ammo = nil
   end
   return items_ammo
end

--==========================================================================================
function getPlayerTotalDamageIncrea(cid)
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "damageincrease") or 0
         local value1 = getItemInfo(item.itemid).damageincrease
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total + storage
end

function getPlayerTotalDamageReduction(cid) 
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "damagereduction") or 0
         local value1 = getItemInfo(item.itemid).damagereduction 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total + storage
end


function getPlayerTotalHealingRuneIncreace(cid) 
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "healingruneincrease") or 0
         local value1 = getItemInfo(item.itemid).healingruneincrease 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total + storage
end

function getPlayerTotalManaRuneIncreace(cid) 
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "manaruneincrease") or 0
         local value1 = getItemInfo(item.itemid).manaruneincrease 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total + storage
end

function getPlayerTotalCriticalHitChance(cid) 
   local total = 0
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "criticalhitchance") or 0
         local value1 = getItemInfo(item.itemid).criticalhitchance 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total
end


function getPlayerTotalCriticalHitDamege(cid) 
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.critical_damage)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "criticalhitdamage") or 0
         local value1 = getItemInfo(item.itemid).criticalhitdamage 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total + storage
end

function getPlayerTotalDamagePenetrate(cid) 
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "damagepenetration") or 0
         local value1 = getItemInfo(item.itemid).damagepenetration 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total + storage
end

function getPlayerTotalAttack(cid)
   local total = 0
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "attack") or 0
         local value1 = getItemInfo(item.itemid).attack 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total +getPlayerMoreWeaponAttack(cid)
end

function getPlayerTotalAttackSpeed(cid)
   local total = 0
   local attackspeed_spell = 0 
   if getPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_spell) > 0 then
      attackspeed_spell = 20 
   end
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.attack_speed)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "attackspeed") or 0
         local value1 = getItemInfo(item.itemid).attackspeed 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total + storage + attackspeed_spell
end

function getPlayerTotalMaxHealth(cid)
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.max_health)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemInfo(item.itemid).abilities.maxhealthpercent 
         local maxhealth = 0 
         if tonumber(getItemInfo(item.itemid).abilities.maxhealthpercent) > 100 then 
            maxhealth = tonumber(getItemInfo(item.itemid).abilities.maxhealthpercent)-100 or 0
         end
         if value ~= nil then
            total = total + maxhealth
         end
      end
   end
   return total + storage + getPlayerMaxHealth(cid)
end

function getPlayerTotalMaxMana(cid)
   local total = 0
   local storage = getPlayerStorageValue(cid, PlayerStorageKeys.max_mana)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemInfo(item.itemid).abilities.maxmanapercent 
         local maxmana = 0 
         if tonumber(getItemInfo(item.itemid).abilities.maxmanapercent) > 100 then 
            maxmana = tonumber(getItemInfo(item.itemid).abilities.maxmanapercent)-100 or 0
         end
         if value ~= nil then
            total = total + maxmana
         end
      end
   end
   return total + storage + getPlayerTotalMana(cid)
end

function getPlayerTotalLifeLeech(cid)
   local total = 0
   --local storage = getPlayerStorageValue(cid, PlayerStorageKeys.max_mana)
   for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
      local item = getPlayerSlotItem(cid, i)
      if item.itemid > 0 then
         local value = getItemAttribute(item.uid, "lifeleech") or 0
         local value1 = getItemInfo(item.itemid).lifeleech 
         if value == 0 then
            total = total + value1
         else
            total = total + value
         end
      end
   end
   return total --+ storage
end

function getPlayerTotalManaleech(cid)
   local total = 0
 --  local storage = getPlayerStorageValue(cid, PlayerStorageKeys.max_mana)
 for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
   local item = getPlayerSlotItem(cid, i)
   if item.itemid > 0 then
      local value = getItemAttribute(item.uid, "manaleech") or 0
      local value1 = getItemInfo(item.itemid).manaleech 
      if value == 0 then
         total = total + value1
      else
         total = total + value
      end
   end
end
   return total --+ storage
end

function getPlayerTotalManaPerSecond(cid)
   local total = 0
 --  local storage = getPlayerStorageValue(cid, PlayerStorageKeys.max_mana)
 for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
   local item = getPlayerSlotItem(cid, i)
   if item.itemid > 0 then
      local value = getItemAttribute(item.uid, "managain") or 0
      local value1 = getItemInfo(item.itemid).abilities.managain 
      if value == 0 then
            total = total + value1 + value
         else
            total = total + value + value1
         end
   end
end
   return total --+ storage
end


function getPlayerTotalHealthPerSecond(cid)
   local total = 0
 --  local storage = getPlayerStorageValue(cid, PlayerStorageKeys.max_mana)
 for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
   local item = getPlayerSlotItem(cid, i)
   if item.itemid > 0 then
      local value = getItemAttribute(item.uid, "healthgain") or 0
      local value1 = getItemInfo(item.itemid).abilities.healthgain 
      if value == 0 then
            total = total + value1 + value
         else
            total = total + value + value1
         end
   end
end
   return total --+ storage
end

