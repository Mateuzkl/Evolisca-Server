function onSay(cid, words, param, channel)
    local storage = PlayerStorageKeys.bug_report_exhaustion
    local delaytime = 120
    local a = "data/logs/bugs.txt"
    if(param == '') then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Command param required.")
        return true
    end
    local exhaust = exhaustion.get(cid, storage)
    if(not exhaust) then
        exhaustion.set(cid, storage, delaytime)
        local f = io.open(a, "a+")
        f:write(""..getPlayerName(cid).." reported a bug at " .. os.date("%d %B %Y - %X.", os.time()) .."\n"..param.." [x="..getPlayerPosition(cid).x..", y="..getPlayerPosition(cid).y..", z="..getPlayerPosition(cid).z.."].\n\n----------------------------------------------------------\n")
        f:close()
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your report has been received successfully.")
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You must wait " .. exhaustion.get(cid, storage) .. " seconds to report.")
    end
    return true
end
