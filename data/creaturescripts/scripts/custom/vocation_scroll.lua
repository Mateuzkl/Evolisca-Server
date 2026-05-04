function onTextEdit(cid, item, text)
	unregisterCreatureEvent(cid, "vocation_scroll")

	if (item.itemid ~= 1947) then
		return true
	end

	if (getCreatureCondition(cid, CONDITION_INFIGHT)) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't use the vocation change scroll during a fight.")
		return false
	end

	if (getPlayerStorageValue(cid, 678985) >= 2) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "you can't use more change vocation scroll.")
		return false
	end

	local eqCheck = false
	for i = 0, 10 do
        local eqItems = getPlayerSlotItem(cid, i).uid
      	if eqItems > 0 then
            eqCheck = true
        end
    end
    if eqCheck == true then
    	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to take off all your equipments before doing a vocation change, use depot to put all of your equipments.")
    	return false
    end

    if getPlayerLevel(cid) < 500 then
    	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough level to use this scroll.")
    	return false
    end

	function GetAllVocationId(cid)
        local ret = 0
        local setname = getPlayerVocation(cid)
    	if (setname == 1) then
        	ret = 1
     	elseif (setname == 5) then
     		ret = 1
     	elseif (setname == 9) then
     		ret = 1
        elseif (setname == 2) then
        	ret = 2
        elseif (setname == 6) then
        	ret = 2
        elseif (setname == 10) then
        	ret = 2
        elseif (setname == 3) then
        	ret = 3
        elseif (setname == 7) then
        	ret = 3
        elseif (setname == 11) then
        	ret = 3
        elseif (setname == 4) then
        	ret = 4
        elseif (setname == 8) then
        	ret = 4
        elseif (setname == 12) then
        	ret = 4
        end
        return ret
    end

	text = string.lower(text:trim())
	local vocations = {
		["sorcerer"] = 1,
		["druid"] = 2,
		["paladin"] = 3,
		["knight"] = 4
	}
	
	local vocation = vocations[text]
	if vocation == GetAllVocationId(cid) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't change to a vocation which is your current vocation.")
		return false
	end
	
	if (not vocation or not isInArray ({1, 2, 3, 4}, vocation)) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You wrote wrong vocation name, choose from (sorcerer, druid, paladin or knight)")
		return false
	end

    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage))
	setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.critical_chance, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.dodge, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_amount, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.manaleech_amount, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.max_health, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.max_mana, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_damage_amount, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_time, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.mana_cost_reduction, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.player_luck, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.jungle_warrior_bonus_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.tortoise_attr_npc, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.vocation_change_reset_npc_talent, 0)
	setPlayerStorageValue(cid, PlayerStorageKeys.lizard_spell_quest_check, 0)  --- buff spell quest

	setPlayerStorageValue(cid, 4541012,getPlayerStorageValue(cid, 4541012) +1)

	local guid = getPlayerGUID(cid)
	addEvent(function()
		if (not doPlayerSave(cid)) then
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Something wrong happened during save, contact Administrator.")
			return
		end

		doPlayerSwitchSaving(cid)
		doCreatureSetNoMove(cid, true)
		if (isPlayerSaving(cid)) then
			doPlayerSwitchSaving(cid)
		end

		local info = getVocationInfo(vocation)
        local lvl = getPlayerLevel(cid)
		local newHealth = info.healthGain * (lvl - 8) + 185
		local newMana = info.manaGain * (lvl - 8 ) + 35
		local newCap = info.capacity * (lvl - 8 ) + 400		
		
		if (not db.executeQuery("UPDATE `players` SET `vocation` = " .. vocation .. ", `health` = "..newHealth..", `healthmax` = "..newHealth..", `mana` = "..newMana..", `manamax` = "..newMana..", `maglevel` = 0, `cap` = "..newCap.." WHERE `id` = " .. guid) or not db.executeQuery("UPDATE `player_skills` SET `value` = 10, `count` = 0 WHERE `player_id` = " .. guid)) then
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Something wrong happened during vocation change, contact Administrator.")
			return false
		end

		doRemoveCreature(cid)

	end, 100)
	return true
end
