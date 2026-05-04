function onExtendedOpcode(cid, opcode, buffer)
  if opcode == 105 then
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

    local attribute_points = getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage)
    local damage_increase = getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage)
    local damage_reduction = getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage)
    local critical_damage = getPlayerStorageValue(cid, PlayerStorageKeys.critical_damage)
    local damage_penetration = getPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate)
    local attack_speed = getPlayerStorageValue(cid, PlayerStorageKeys.attack_speed)
    local healing_rune_increase = getPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase)
    local mana_rune_increase = getPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase)
    local max_health_percent = getPlayerStorageValue(cid, PlayerStorageKeys.max_health)
    local max_mana_percent = getPlayerStorageValue(cid, PlayerStorageKeys.max_mana)
    local mods_spell_power = getPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_damage_amount)
    local mods_spell_time = getPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_time)
    local mana_cost_reduction = getPlayerStorageValue(cid, PlayerStorageKeys.mana_cost_reduction)
    local luck = getPlayerStorageValue(cid, PlayerStorageKeys.player_luck)
    local stun = getPlayerStorageValue(cid, PlayerStorageKeys.stun_chance_talent)

    if action == "refresh" then 
       local reduction_limits = 0
      if isSorcerer(cid) or isDruid(cid) then
  reduction_limits = 30
elseif isPaladin(cid) then
  reduction_limits = 40
elseif isKnight(cid) then
  reduction_limits = 50
end
      local fullInfo = {
    points = getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage),
    tokens = getPlayerItemCount(cid, 25380),
    talentInfo = {
        [1] = {icon = "images/damageincrease", name = "Damage Increase", value = damage_increase.."/200", desc = "Each talent point corresponds to a 1% increase."},
        [2] = {icon = "images/reduction", name = "Damage Reduction", value = damage_reduction.."/"..reduction_limits.."", desc = "10 talent point corresponds to a 1% reduction."},
        [3] = {icon = "images/critical", name = "Critical Damage", value = critical_damage.."/300", desc = "A way to deal more damage than usual."},
        [4] = {icon = "images/penetration", name = "Damage Penetration", value = damage_penetration.."/20", desc = "for each point, you will ignore 1 damage reduction from your opponent"},
        [5] = {icon = "images/health", name = "Max Health Percent", value = max_health_percent.."/125", desc = "Increases your health by a percentage of your base health."},
        [6] = {icon = "images/mana", name = "Max Mana Percent", value = max_mana_percent.."/125", desc = "Increases your mana by a percentage of your base mana."},
        --[7] = {icon = "images/atk speed", name = "Attack Speed", value = attack_speed.."/50", desc = "Increases your weapon's attack speed per second."},
        [7] = {icon = "images/healingincrease", name = "Consumable Health Increase", value = healing_rune_increase.."/150", desc = "Increases the health done by runes and potions."},
        [8] = {icon = "images/manaincrease", name = "Consumable Mana Increase", value = mana_rune_increase.."/150", desc = "Increases the mana done by runes and potions."},
        [9] = {icon = "images/modsspellpower", name = "Buffs Spell Amount", value = mods_spell_power.."/10", desc = "Enhance the quantity of buff spells granted\n{Concentration  - Defensive Stance - Frenzy}."},
        [10] = {icon = "images/modsspelltime", name = "Buffs Spell Time", value = mods_spell_time.."/20", desc = "Extend the duration of buff spells\n{Concentration  - Defensive Stance - Frenzy}."},
        [11] = {icon = "images/manacostreduction", name = "Mana Cost Reduction", value = mana_cost_reduction.."/20", desc = "Increase Mana Cost Reduction by 1% per rank."},
        [12] = {icon = "images/luck", name = "Luck", value = luck.."/20", desc = "Each rank increases Luck by 1% and enhances the chances of obtaining loot from\n[dungeons, daily rewards, cursed chests, and boss encounter]."},
        [13] = {icon = "images/atk speed", name = "Stun", value = stun.."/50", desc = "Each rank increases stun by 0.30% and enhances the chances of stunning your target for 1 second.]."},
    }
}
     doSendPlayerExtendedOpcode(cid,105, json.encode({action = "refresh", data = fullInfo})) 
   end

--===================================================================================================================================
--===================================================================================================================================
--===================================================================================================================================
if action == "add" then 
  local count = tonumber(data.amount)
  local use_module_level = getPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use)
  if getPlayerLevel(cid) < 500 and (count + getPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use)) >= 41 then
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have reached the talent level cap, next talent cap level 500 {80}.")
    return true
  end
    if getPlayerLevel(cid) >= 500 and getPlayerLevel(cid) < 1100 and (count + getPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use)) >= 121 then
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have reached the talent level cap, next talent cap level 1100 {Unlimited}.")
    return true
  end

  if type(count) ~= "number" then
     doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid value.")
    return true
  end
  if count <= 0 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Check if the new value is greater than 0.")
    count = 0
    return true
  end
  if count ~= math.floor(count) then
    count = math.floor(count)
  end

  if data.talentName == "Damage Increase" then
    if(attribute_points - count >= 0) then
      local limit = damage_increase + count
      if limit > 200 then
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 200 talents points into your Damage Increase talents.")
        return true
      end
      setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
      setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage, damage_increase + count)
      if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
      local data_msg= "You've spent "..count.." talent points on Damage Increase,each talent point corresponds to a 1% increase."
      doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = data_msg})) 
     else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
    end
--===================================================================================================================================
elseif data.talentName == "Damage Reduction" then
  if (attribute_points - (count*10) >= 0) then
    local reduction_limit = 0
      if isSorcerer(cid) or isDruid(cid) then
  reduction_limit = 30
elseif isPaladin(cid) then
  reduction_limit = 40
elseif isKnight(cid) then
  reduction_limit = 50
end
    local limit = damage_reduction + (count)
    if limit > reduction_limit then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than "..reduction_limit.." talents points into your Damage Reduction talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - (count*10))
    setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage, damage_reduction + (count))
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + (count))
  end
    local data_msg= "You've spent "..(count*10).." talent points on Damage Reduction,10 talent point corresponds to a 1% reduction."
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = data_msg})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points,10 talent point corresponds to a 1% reduction.")
  end
--===================================================================================================================================
elseif data.talentName == "Critical Damage" then
  if (attribute_points - count >= 0) then
    local limit = critical_damage + count
    if limit > 300 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 300 talents points into your Critical Damage talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage, critical_damage + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Critical Damage."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Damage Penetration" then
  if (attribute_points - count >= 0) then
    local limit = damage_penetration + count
    if limit > 20 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 20 talents points into your Damage Penetration talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate, damage_penetration + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Damage Penetration."})) 
   else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--[[===================================================================================================================================
elseif data.talentName == "Attack Speed" then
  if (attribute_points - count >= 0) then
    local limit = attack_speed + count
    if limit > 50 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 50 talents points into your Attack Speed talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed, attack_speed + count)
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Attack Speed."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
]]--===================================================================================================================================
elseif data.talentName == "Consumable Health Increase" then
  if (attribute_points - count >= 0) then
    local limit = healing_rune_increase + count
    if limit > 150 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 150 talents points into your Consumable Health Increase talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase, healing_rune_increase + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Consumable Health Increase."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Consumable Mana Increase" then
  if (attribute_points - count >= 0) then
    local limit = mana_rune_increase + count
    if limit > 150 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 150 talents points into your Consumable Mana Increase talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase, mana_rune_increase + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Consumable Mana Increase."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Max Health Percent" then
  setPlayerStorageValue(cid, 947495, 1)
  if (attribute_points - count >= 0) then
    local limit = max_health_percent + count
    if limit > 125 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 125 talents points into your Max Health Percent talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.max_health, max_health_percent + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Max Health Percent."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Max Mana Percent" then
  setPlayerStorageValue(cid, 947495, 1)
  if (attribute_points - count >= 0) then
    local limit = max_mana_percent + count
    if limit > 125 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 125 talents points into your Max Mana Percent talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.max_mana, max_mana_percent + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Max Mana Percent."})) 
  else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--==================================================================================================================================
--===================================================================================================================================
elseif data.talentName == "Buffs Spell Amount" then
  if (attribute_points - count >= 0) then
    local limit = mods_spell_power + count
    if limit > 10 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 10 talent points into your Buffs Spell Amount talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_damage_amount, mods_spell_power + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Buffs Spell Amount."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Buffs Spell Time" then
  if (attribute_points - count >= 0) then
    local limit = mods_spell_time + count
    if limit > 20 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 20 talents points into your Buffs Spell time talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_time, mods_spell_time + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Buffs Spell time."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Mana Cost Reduction" then
  if (attribute_points - count >= 0) then
    local limit = mana_cost_reduction + count
    if limit > 20 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 20 talents points into your Mana Cost Reduction talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mana_cost_reduction, mana_cost_reduction + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Mana Cost Reduction."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Luck" then
  if (attribute_points - count >= 0) then
    local limit = luck + count
    if limit > 20 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 20 talents points into your Luck talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.player_luck, luck + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to Luck."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
elseif data.talentName == "Stun" then
  if (attribute_points - count >= 0) then
    local limit = stun + count
    if limit > 50 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You can not add more than 50 talents points into your stun talents.")
      return true
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points - count)
    setPlayerStorageValue(cid, PlayerStorageKeys.stun_chance_talent, stun + count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level + count)
  end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've added "..count.."% talent to stunning."})) 
    else
   doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough talent points.")
  end
--===================================================================================================================================
end
return true
end
--==================================================================================================================================
--==================================================================================================================================
--==================================================================================================================================
--==================================================================================================================================
if action == "remove" then
  local use_module_level = getPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use)
  local count = tonumber(data.amount)
    if type(count) ~= "number" then
     doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Invalid value.")
    return true
  end
  if count <= 0 then
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Check if the new value is greater than 0.")
    count = 0
    return true
  end
  if count ~= math.floor(count) then
    count = math.floor(count)
  end
  if data.talentName == "Damage Increase" then
    if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
      return true
    end
    if(damage_increase >= count) then
      setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
      setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage, damage_increase - count)
      if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
  if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
      doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Damage Increase."})) 
    else
      doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
      doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough damage increase talents.")
    end
--===================================================================================================================================
elseif data.talentName == "Damage Reduction" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(damage_reduction >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + (count*10))
    setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage, damage_reduction - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Damage Reduction."})) 
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough damage reduction talents.")
  end
--===================================================================================================================================
elseif data.talentName == "Critical Damage" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(critical_damage >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage, critical_damage - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Critical Damage."})) 
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough critical damage talents.")
  end
--===================================================================================================================================
elseif data.talentName == "Damage Penetration" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(damage_penetration >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate, damage_penetration - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Damage Penetration."})) 
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough damage penetration talents.")
  end
--===================================================================================================================================
elseif data.talentName == "Consumable Health Increase" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(healing_rune_increase >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase, healing_rune_increase - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Consumable Health Increase."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough Consumable Health Increase talents.")
  end
--===================================================================================================================================
elseif data.talentName == "Consumable Mana Increase" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(mana_rune_increase >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase, mana_rune_increase - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Consumable Mana Increase."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough Consumable Mana Increase talents.")
  end
--[[===================================================================================================================================
elseif data.talentName == "Attack Speed" then
  if getPlayerItemCount(cid,25380) < count then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(attack_speed >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed, attack_speed - count)
    doPlayerRemoveItem(cid,25380, count)
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Attack Speed."})) 
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough attack speed talents.")
  end
]]--===================================================================================================================================
elseif data.talentName == "Max Health Percent" then
  setPlayerStorageValue(cid, 947495, 1)
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(max_health_percent >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.max_health, max_health_percent - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Max Health Percent."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough max health percent talents.")
  end
--===================================================================================================================================
elseif data.talentName == "Max Mana Percent" then
  setPlayerStorageValue(cid, 947495, 1)
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(max_mana_percent >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.max_mana, max_mana_percent - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
   if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Max Mana Percent."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough max mana percent talents.") 
  end
--===================================================================================================================================
elseif data.talentName == "Buffs Spell Amount" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(mods_spell_power >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_damage_amount, mods_spell_power - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Buffs Spell Amount."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough Buffs Spell Amount talents.") 
  end
--===================================================================================================================================
elseif data.talentName == "Buffs Spell Time" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(mods_spell_time >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_time, mods_spell_time - count)
    if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Buffs Spell time."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough Buffs Spell time talents.") 
  end
--===================================================================================================================================
elseif data.talentName == "Mana Cost Reduction" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(mana_cost_reduction >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.mana_cost_reduction, mana_cost_reduction - count)
     if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Mana Cost Reduction."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough Mana Cost Reduction talents.") 
  end
--===================================================================================================================================
elseif data.talentName == "Luck" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(luck >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.player_luck, luck - count)
     if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from Luck."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough Luck talents.") 
  end
--===================================================================================================================================
elseif data.talentName == "Stun" then
  if getPlayerItemCount(cid,25380) < count and getPlayerLevel(cid) >= 300 then
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough tokens.")
    return true
  end
  if(stun >= count) then
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, attribute_points + count)
    setPlayerStorageValue(cid, PlayerStorageKeys.stun_chance_talent, stun - count)
     if getPlayerLevel(cid) < 1100 then
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, use_module_level - count)
  end
    if getPlayerLevel(cid) >= 300 then
      doPlayerRemoveItem(cid,25380, count)
    end
    doSendPlayerExtendedOpcode(cid,105, json.encode({action = "bought", data = "You've removed "..count.."% talent from stunning."}))
  else
    doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You don't have enough stunning talents.") 
  end
--===================================================================================================================================
end
end
return true
end --end code 105
return true
end