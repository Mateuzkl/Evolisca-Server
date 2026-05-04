function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        if getPlayerStorageValue(cid, PlayerStorageKeys.use_rest_talent_potion_again) >= os.time() then
        local time_left = timeString(getPlayerStorageValue(cid, PlayerStorageKeys.use_rest_talent_potion_again) - os.time())
    return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, You cannot use another reset talent potion again in "..time_left..".") 
    end 

    local total_talent = getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage)
    if total_talent >= 0  then
    setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.Damage_Penetrate, 0)
    --setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.lifeleech_amount, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.manaleech_amount, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_chance, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.max_health, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.max_mana, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_damage_amount, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.mods_spell_time, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.mana_cost_reduction, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.player_luck, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.talent_module_use, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.super_damage_reduction, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.super_critical_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.super_increase_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.stun_chance_talent, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.bosses_reduction_damage, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.bosses_damage_increase, 0)
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, total_talent)
    doPlayerSetStorageValue(cid, PlayerStorageKeys.use_rest_talent_potion_again, math.floor(os.time() + 36000))
    doRemoveItem(item.uid, 1)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "All your talent points have been reset, and you have received your talent points back, you can use rest talent every 10 hours.")
    doRemoveCreature(cid)
end
end
    return true
end
