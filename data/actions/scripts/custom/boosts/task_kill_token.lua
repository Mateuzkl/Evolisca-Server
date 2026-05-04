local config = {
    storage = PlayerStorageKeys.task_kill_token,
    time = 1 * 60 * 60   -- 1 hour
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        if getPlayerStorageValue(cid, PlayerStorageKeys.non_pvp_storage) >= 1 then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot use the task token while in Non-PvP mode.")
        end
        local currentTime = os.time()
        local lootPotionExpiration = getPlayerStorageValue(cid, config.storage)
        local remainingBoostTime = lootPotionExpiration and math.max(lootPotionExpiration - currentTime, 0) or 0

        if remainingBoostTime >= 6 * 60 * 60 then
            -- Player already has more than 7 hours of boost time remaining
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot use another task potion while you already have more than 7 hours remaining.")
        end

        local task_kill_token_Time = math.max(getPlayerStorageValue(cid, config.storage) - os.time(), 0)

        if task_kill_token_Time <= 0 then 
          task_kill_token_Time = 3600
      else
    task_kill_token_Time = task_kill_token_Time + 3600 -- Add 1 hour to the existing boost time
end

doPlayerSetStorageValue(cid, config.storage, os.time() + task_kill_token_Time)
--local test = {
  --  {id = 1, img = "loot_boost", tooltip = "Loot Boost\nYou have been increased your Loot Drop Rate by 100%", isTimed = true, time = task_kill_token_Time}
--}
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You activated task token and getting double task kills for 1 hours.")
--doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = test}))
doSendMagicEffect(getPlayerPosition(cid), 30)
doRemoveItem(item.uid, 1)
end
return true
end