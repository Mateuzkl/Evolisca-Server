function onUse(cid, item, fromPosition, itemEx, toPosition)
    local dungeon_today = getPlayerStorageValue(cid, PlayerStorageKeys.dungeons_Today)
    if isPlayer(cid) then
         if getPlayerStorageValue(cid, PlayerStorageKeys.dungeon_rest_token_time) >= os.time() then
            time = timeString(getCreatureStorage(cid, PlayerStorageKeys.dungeon_rest_token_time) - os.time())
            return doPlayerSendCancel(cid, "You have to wait "..time.." to be able to use another silver token.")
        end
        local total_dungeon = 0
        if(isGoldenAccount(cid)) then
            total_dungeon = 5 - dungeon_today
        else
             total_dungeon = 4 - dungeon_today
         end
    if dungeon_today >= 3 then
        doCreatureSetStorage(cid, PlayerStorageKeys.dungeons_Today, dungeon_today - 1)
        doPlayerSetStorageValue(cid, PlayerStorageKeys.dungeon_rest_token_time, math.floor(os.time() + 24*60*60))
         doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Your dungeon charge has been increased by +1.")
        doRemoveItem(item.uid, 1)
    else
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can utilize this token if you have completed three or more dungeons.")
end
end
    return true
end