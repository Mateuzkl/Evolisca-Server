function onUse(cid, item, frompos, item2, topos)
      if (exhaustion.check(cid, 17102)) then
        doPlayerSendCancel(cid, "You are exhausted.")
        return true
   end
    exhaustion.set(cid, 17102, 3)
    local cooldown_storage = PlayerStorageKeys.daily_boss_chellenge_chest_cooldown
    local max_talents = 50
    local max_number = math.random(1, 3)
    local current_talents = getPlayerStorageValue(cid, PlayerStorageKeys.total_talent_get_from_daily_challenge) -- Get current total
    if current_talents < 0 then current_talents = 0 end

    local remaining_talents = max_talents - current_talents

    if remaining_talents <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have received the maximum number of talents from this challenge!")
        return true
    end

    local talents_to_add = math.min(max_number, remaining_talents)

    for i = 1, talents_to_add do
        addAttributePoint(cid)
    end
    setPlayerStorageValue(cid, PlayerStorageKeys.total_talent_get_from_daily_challenge, current_talents + talents_to_add)
doCreatureSetStorage(cid, PlayerStorageKeys.how_many_done_daily_boss_chellenge, getCreatureStorage(cid, PlayerStorageKeys.how_many_done_daily_boss_chellenge)+1)
doPlayerSetStorageValue(cid, cooldown_storage, math.floor(os.time() + 26 * 60 * 60))
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have gained " .. talents_to_add .. " talents. You have now accumulated a total of " .. (current_talents + talents_to_add) .. " talents from this challenge.")
doTeleportThing(cid, {x = 16823, y = 16727, z = 7})
            if getCreatureStorage(cid, PlayerStorageKeys.how_many_done_daily_boss_chellenge) == 30 then
                doPlayerAddTitle(cid, 6)
                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You unlocked Grinding Machine title.")
            end
    return true
end
