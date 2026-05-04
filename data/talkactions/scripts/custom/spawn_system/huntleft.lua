function onSay(cid, words, param)
    local today = tonumber(os.date("%Y%m%d"))
    local used = getPlayerStorageValue(cid, HUNT_TIME_STORAGE) or 0

    if getPlayerStorageValue(cid, HUNT_DATE_STORAGE) ~= today then
        used = 0
    end

    local remaining = math.max(0, HUNT_TIME_LIMIT - used)
    local minutes = math.floor(remaining / 60)
    local seconds = remaining % 60

    local message = ""
    if remaining >= 3600 then
        local hours = math.floor(minutes / 60)
        minutes = minutes % 60
        local hourText = (hours == 1) and "1 hour" or (hours .. " hours")
        local minText = (minutes == 1) and "1 minute" or (minutes .. " minutes")
        message = "You have " .. hourText .. " and " .. minText .. " of hunting time left today."
    else
        local minText = (minutes == 1) and "1 minute" or (minutes .. " minutes")
        local secText = (seconds == 1) and "1 second" or (seconds .. " seconds")
        message = "You have " .. minText .. " and " .. secText .. " of hunting time left today."
    end
print("Used:", used, "Now:", os.time(), "Entry:", getPlayerStorageValue(cid, HUNT_ENTRY_TIME))

    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, message)
    return true
end
