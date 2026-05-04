local config = {
    storage = PlayerStorageKeys.Exp_potion_time,
    time = 1 * 60 * 60   -- 1 hour
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local currentTime = os.time()
        local expPotionExpiration = getPlayerStorageValue(cid, config.storage)
        local remainingBoostTime = expPotionExpiration and math.max(expPotionExpiration - currentTime, 0) or 0

        if remainingBoostTime >= 6 * 60 * 60 then
            -- Player already has more than 7 hours of boost time remaining
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot use another exp potion while you already have more than 7 hours remaining.")
        end

        local Exp_potion_Time = math.max(getPlayerStorageValue(cid, config.storage) - os.time(), 0)

        if Exp_potion_Time <= 0 then 
          Exp_potion_Time = 3600
      else
    Exp_potion_Time = Exp_potion_Time + 3600 -- Add 1 hour to the existing boost time
end

doPlayerSetStorageValue(cid, config.storage, os.time() + Exp_potion_Time)
local test = {
    {id = 2, img = "exp_boost", tooltip = "Exp Boost\nYou have increased your EXP Rate by 25%", isTimed = true, time = Exp_potion_Time}
}
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You activated exp potion and getting 25% extra exp for 1 hour.")
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = test}))
doSendMagicEffect(getPlayerPosition(cid), 30)
doRemoveItem(item.uid, 1)
end
return true
end