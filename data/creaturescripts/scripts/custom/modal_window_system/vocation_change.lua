function onModalWindow(cid, modalWindowId, buttonId, choiceId)
    if modalWindowId ~= MODAL_VOCATION_SCROLL then return false end
    if buttonId ~= 1 then return true end

    local vocId = getPlayerStorageValue(cid, STORAGE_VOCATION_CHOICE + choiceId)
    if vocId <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Invalid selection.")
        return true
    end

    -- Cleanup storage for choices
    for i = 1, #vocationOptions do
        setPlayerStorageValue(cid, STORAGE_VOCATION_CHOICE + i, -1)
    end

    -- Validation
    if getCreatureCondition(cid, CONDITION_INFIGHT) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't use this system during a fight.")
        return true
    end

    if getPlayerStorageValue(cid, 678985) >= 2 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't use more vocation change.")
        return true
    end

    for i = CONST_SLOT_HEAD, CONST_SLOT_AMMO do
        if getPlayerSlotItem(cid, i).uid > 0 then
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Unequip all your items to can use this system.")
            return true
        end
    end

    if getPlayerLevel(cid) < 500 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need level 500+ to can change yoyr vocation.")
        return true
    end

    if vocId == getBaseVocation(cid) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You're already this vocation.")
        return true
    end

    -- Check premium points
    local premiumPoints = getPlayerPoints(cid)
    if premiumPoints < 3000 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need at least 3000 premium points.")
        return true
    end
    setPlayerPoints(cid, premiumPoints - 3000)

    -- Reset storages
    local storages = {
        PlayerStorageKeys.attribute_points_storage, PlayerStorageKeys.attack_speed,
        PlayerStorageKeys.critical_chance, PlayerStorageKeys.critical_damage,
        PlayerStorageKeys.increase_damage, PlayerStorageKeys.reduction_damage,
        PlayerStorageKeys.super_damage_reduction, PlayerStorageKeys.super_critical_damage,
        PlayerStorageKeys.super_increase_damage, PlayerStorageKeys.Damage_Penetrate,
        PlayerStorageKeys.healing_rune_increase, PlayerStorageKeys.mana_rune_increase,
        PlayerStorageKeys.dodge, PlayerStorageKeys.lifeleech_amount, PlayerStorageKeys.manaleech_amount,
        PlayerStorageKeys.max_health, PlayerStorageKeys.max_mana, PlayerStorageKeys.stun_chance_talent,
        PlayerStorageKeys.mods_spell_damage_amount, PlayerStorageKeys.mods_spell_time,
        PlayerStorageKeys.mana_cost_reduction, PlayerStorageKeys.player_luck,
        PlayerStorageKeys.jungle_warrior_bonus_npc, PlayerStorageKeys.increase_damage_npc,
        PlayerStorageKeys.reduction_damage_npc, PlayerStorageKeys.attack_speed_npc,
        PlayerStorageKeys.tortoise_attr_npc, PlayerStorageKeys.talent_module_use,
        PlayerStorageKeys.vocation_change_reset_npc_talent, PlayerStorageKeys.lizard_spell_quest_check,
        PlayerStorageKeys.bosses_reduction_damage, PlayerStorageKeys.bosses_damage_increase
    }

    for _, key in ipairs(storages) do
        setPlayerStorageValue(cid, key, 0)
    end

    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage))
    setPlayerStorageValue(cid, 4541012, getPlayerStorageValue(cid, 4541012) + 1)
    setPlayerStorageValue(cid, 678985, getPlayerStorageValue(cid, 678985) + 1)
    setPlayerStorageValue(cid, 679164, 1)

    -- SQL change
    local lvl = getPlayerLevel(cid)
    local info = getVocationInfo(vocId)
    local newHealth = info.healthGain * (lvl - 8) + 185
    local newMana = info.manaGain * (lvl - 8) + 35
    local newCap = info.capacity * (lvl - 8) + 400
    local guid = getPlayerGUID(cid)

    addEvent(function()
        if not doPlayerSave(cid) then
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Error saving character.")
            return
        end

        doCreatureSetNoMove(cid, true)
        if isPlayerSaving(cid) then
            doPlayerSwitchSaving(cid)
        end

        local query = "UPDATE `players` SET `vocation` = "..vocId..", `health` = "..newHealth..", `healthmax` = "..newHealth..", `mana` = "..newMana..", `manamax` = "..newMana..", `maglevel` = 0, `cap` = "..newCap.." WHERE `id` = "..guid
        local skillsQuery = "UPDATE `player_skills` SET `value` = 10, `count` = 0 WHERE `player_id` = "..guid

        if not db.executeQuery(query) or not db.executeQuery(skillsQuery) then
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Error changing vocation.")
            return
        end

        doSendMagicEffect(getCreaturePosition(cid), CONST_ME_FIREWORK_RED)
        doRemoveCreature(cid)
    end, 100)

    return true
end
