local config = {
    storage = PlayerStorageKeys.dungeon_exp_potion,
    time = 1 * 60 * 60   -- 1 hour
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
        local currentTime = os.time()
        local expPotionExpiration = getPlayerStorageValue(cid, config.storage)
        local remainingBoostTime = expPotionExpiration and math.max(expPotionExpiration - currentTime, 0) or 0

        if remainingBoostTime >= 6 * 60 * 60 then
            -- Player already has more than 7 hours of boost time remaining
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot use another dungeon exp potion while you already have more than 7 hours remaining.")
        end

        local Dung_Exp_Time = math.max(getPlayerStorageValue(cid, config.storage) - os.time(), 0)

        if Dung_Exp_Time <= 0 then 
          Dung_Exp_Time = 3600
      else
    Dung_Exp_Time = Dung_Exp_Time + 3600 -- Add 1 hour to the existing boost time
end

doPlayerSetStorageValue(cid, config.storage, os.time() + Dung_Exp_Time)
local dungeon_icon = {
     {id = 8, img = "buff_exp_3", tooltip = "Dung Exp Boost\nYou have been increased your EXP Rate by 50%", isTimed = true, time = Dung_Exp_Time}
}
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You activated dunegon exp potion and getting 50% extra exp for 1 hour.")
doSendPlayerExtendedOpcode(cid,150, json.encode({action = "update", data = dungeon_icon}))
doSendMagicEffect(getPlayerPosition(cid), 30)
doRemoveItem(item.uid, 1)
 end
return true
end