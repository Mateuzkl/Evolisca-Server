function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storage = 17575
    local cooldown = 60 * 5 -- 5 minutes

    if globalExhaustion.check(storage) then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Nothing here.")
        doSendMagicEffect(fromPosition, CONST_ME_POFF)
        return false
    end

    globalExhaustion.set(storage, cooldown)

    local scroll = doCreateItemEx(45708, 1)
    if doPlayerAddItemEx(cid, scroll, true) ~= RETURNVALUE_NOERROR then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Your inventory is full.")
        return false
    end

    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a Darklight Pick.")
    return true
end
