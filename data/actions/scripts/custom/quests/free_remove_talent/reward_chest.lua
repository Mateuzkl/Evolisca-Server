function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
local sto_table = {679103, 679104, 679105, 679106}
    if(getStorageRange(cid, sto_table)) then
        if getPlayerStorageValue(cid, PlayerStorageKeys.free_talent_quest_reward_done) < 1 then
        setPlayerStorageValue(cid, PlayerStorageKeys.free_talent_quest_reward_done, 1)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You can now change your talents anytime without requiring any items.")
        addAttributePoint(cid)
    else
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "empty.")
    end
else
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "That looks good to me. I will inform Messo that you're trying to cheat him and will send him the log with your name.")
end
end
    return true
end
