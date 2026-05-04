local config = {
    storage = PlayerStorageKeys.loot_potion_time,
    time = 1 * 60 * 60   -- 1 hour
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local currentTime = os.time()
        local lootPotionExpiration = getPlayerStorageValue(cid, config.storage)
        local remainingBoostTime = lootPotionExpiration and math.max(lootPotionExpiration - currentTime, 0) or 0

        if remainingBoostTime >= 6 * 60 * 60 then
            -- Player already has more than 7 hours of boost time remaining
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot use another loot potion while you already have more than 7 hours remaining.")
        end

        local Loot_potion_Time = math.max(getPlayerStorageValue(cid, config.storage) - os.time(), 0)

        if Loot_potion_Time <= 0 then 
          Loot_potion_Time = 3600
      else
    Loot_potion_Time = Loot_potion_Time + 3600 -- Add 1 hour to the existing boost time
end

doPlayerSetStorageValue(cid, config.storage, os.time() + Loot_potion_Time)
local test = {
    {id = 1, img = "loot_boost", tooltip = "Loot Boost\nYou have been increased your Loot Drop Rate by 100%", isTimed = true, time = Loot_potion_Time}
}
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You activated loot potion and getting 100% extra monsters and bosses loot rate for 1 hour.")
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = test}))
doSendMagicEffect(getPlayerPosition(cid), 30)
doRemoveItem(item.uid, 1)
end
return true
end