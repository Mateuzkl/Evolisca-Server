local config = {
    storage = PlayerStorageKeys.roulette_exp_potion,
    time = 1 * 60 * 60   -- 1 hour
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local currentTime = os.time()
        local expPotionExpiration = getPlayerStorageValue(cid, config.storage)
        local remainingBoostTime = expPotionExpiration and math.max(expPotionExpiration - currentTime, 0) or 0
        local use_roulette_exp_potion_again = getPlayerStorageValue(cid, PlayerStorageKeys.use_roulette_exp_potion_again)

if getPlayerStorageValue(cid, PlayerStorageKeys.use_roulette_exp_potion_again) >= os.time() then
        local time_left = timeString(getPlayerStorageValue(cid, PlayerStorageKeys.use_roulette_exp_potion_again) - os.time())
        --return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one in "..time_left..".") 
    return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, You cannot use another roulette exp potion again in "..time_left..".") 
    end 

        if remainingBoostTime >= 4 * 60 * 60 then
            -- Player already has more than 7 hours of boost time remaining
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot use another roulette exp potion while you already have more than 5 hours remaining.")
        end

        local roulette_Exp_Time = math.max(getPlayerStorageValue(cid, config.storage) - os.time(), 0)

        if roulette_Exp_Time <= 0 then 
          roulette_Exp_Time = 3600
      else
    roulette_Exp_Time = roulette_Exp_Time + 3600 -- Add 1 hour to the existing boost time
end

doPlayerSetStorageValue(cid, config.storage, os.time() + roulette_Exp_Time)
doPlayerSetStorageValue(cid, PlayerStorageKeys.use_roulette_exp_potion_again, math.floor(os.time() + 21600))
--local event_icon = {
  --   {id = 8, img = "buff_exp_3", tooltip = "Dung Exp Boost\nYou have been increased your EXP Rate by 75%", isTimed = true, time = Event_Exp_Time}
--}
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You activated roulette exp potion and getting 200% extra exp for 1 hour.")
--doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = event_icon}))
doSendMagicEffect(getPlayerPosition(cid), 30)
doRemoveItem(item.uid, 1)
 end
return true
end