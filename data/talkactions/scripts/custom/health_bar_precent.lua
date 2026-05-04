function onSay(cid, words, param, channel)
    local storage = PlayerStorageKeys.change_health_bar_stats
local exhau_storage = PlayerStorageKeys.change_health_bar_stats_exha
if getPlayerStorageValue(cid,exhau_storage) > os.time() then
                time = timeString(getCreatureStorage(cid, exhau_storage) - os.time())
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "sorry, you will be able to use this command again in "..time..".")
                return true 
            end

    if (param == '') then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Please choose (!changestats on) or (!changestats off) to enable or disable health bar percentage.")
        return true
    end

    if (param == 'off') and getPlayerStorageValue(cid, storage) <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your health bar percentage mode is already disabled.")
    elseif (param == 'off') and getPlayerStorageValue(cid, storage) >= 1 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your health bar percentage has been disabled.")
        setPlayerStorageValue(cid, storage, 0)
            doPlayerSetStorageValue(cid, exhau_storage, math.floor(os.time() + 1 * 60 * 60))
    elseif (param == 'on') and getPlayerStorageValue(cid, storage) == 1 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your health bar is already in percentage mode.")
    elseif (param == 'on') and getPlayerStorageValue(cid, storage) <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your health bar percentage already enabled.")
        setPlayerStorageValue(cid, storage, 1)
            doPlayerSetStorageValue(cid, exhau_storage, math.floor(os.time() + 1 * 60 * 60))
    end
    return true
end
