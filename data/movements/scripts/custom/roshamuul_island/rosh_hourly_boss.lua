function onStepIn(cid, item, position, fromPosition)
    if(not isPlayer(cid)) then
        return true
    end

if(getPlayerLevel(cid) < 1200) then
        doTeleportThing(cid, fromPosition)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough level, level required 1200.")
    doSendMagicEffect(position, CONST_ME_MAGIC_BLUE)
    return true
    end

if getPlayerStorageValue(cid, PlayerStorageKeys.roshamuul_hourly_boss) >= 2 then
doTeleportThing(cid, {x = 2482, y = 296, z = 7})
else
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to done with Yassen first to can enter here.")
    doTeleportThing(cid, fromPosition)
end

    return true
end