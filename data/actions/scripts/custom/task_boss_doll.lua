function onUse(cid, item, fromPosition, itemEx, toPosition)
    if (exhaustion.get (cid, 99902)) then
        doSendMagicEffect(getPlayerPosition(cid), 0)
return true
end
    if isPlayer(cid) then
        sendCatacombWindowBossDoll(cid)
        exhaustion.set(cid, 99902, 5)
        end
    return true
end
