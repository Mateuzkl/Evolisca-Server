function onUse(cid, item, fromPosition, itemEx, toPosition)
    if exhaustion.check(cid, PlayerStorageKeys.module_exhausted) then
        return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
    end
    exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)

    local premiumPoints = getPlayerPoints(cid)
    if premiumPoints < 3000 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need at least 3000 premium points to change vocation.")
        return true
    end

    registerCreatureEvent(cid, "vocation_scroll")
    onVocationScrollUse(cid)
    return true
end
