function onSay(cid, words, param, channel)
	if getPlayerLevel(cid) >= 8 then
        for i = 65000, 65100 do
            doCreatureSetStorage(cid, i, -1)
        end
        for i = 1500, 1600 do
            doCreatureSetStorage(cid, i, -1)
        end
        doCreatureSetStorage(cid, 750000, -1)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE,"Your tasks from Grizzly Adams have been reset.")
    end
	return true
end