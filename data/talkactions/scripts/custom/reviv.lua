function onSay(cid, words, param)
     if getPlayerLevel(cid) < 1500 then
         doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can't use this system if you blow level 1500.")
        doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
        return false
    end
    local currentTime = os.time()
    local storedTime = getPlayerStorageValue(cid, 679165)

    if storedTime == -1 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Revive charge is ready to use.")
    elseif storedTime > currentTime then
        local timeLeft = storedTime - currentTime
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Revive charge is on cooldown for " .. timeString(timeLeft) .. ".")
    else
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Revive charge is ready to use.")
    end

    return true
end