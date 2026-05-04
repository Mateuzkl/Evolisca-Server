local config = {
    storage = PlayerStorageKeys.event_exp_potion,
    time = 1 * 60 * 60   -- 1 hour
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local currentTime = os.time()
        local expPotionExpiration = getPlayerStorageValue(cid, config.storage)
        local remainingBoostTime = expPotionExpiration and math.max(expPotionExpiration - currentTime, 0) or 0

        if remainingBoostTime >= 4 * 60 * 60 then
            -- Player already has more than 7 hours of boost time remaining
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot use another event exp potion while you already have more than 5 hours remaining.")
        end

        local Event_Exp_Time = math.max(getPlayerStorageValue(cid, config.storage) - os.time(), 0)

        if Event_Exp_Time <= 0 then 
          Event_Exp_Time = 3600
      else
    Event_Exp_Time = Event_Exp_Time + 3600 -- Add 1 hour to the existing boost time
end

doPlayerSetStorageValue(cid, config.storage, os.time() + Event_Exp_Time)
--local event_icon = {
  --   {id = 8, img = "buff_exp_3", tooltip = "Dung Exp Boost\nYou have been increased your EXP Rate by 75%", isTimed = true, time = Event_Exp_Time}
--}
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You activated event exp potion and getting 75% extra exp for 1 hour.")
--doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = event_icon}))
doSendMagicEffect(getPlayerPosition(cid), 30)
doRemoveItem(item.uid, 1)
 end
return true
end