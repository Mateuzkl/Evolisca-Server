function onStepIn(cid, item, position, fromPosition)
    if(not isPlayer(cid)) then
        return true
    end

if(getPlayerLevel(cid) < 1200) then
        doTeleportThing(cid, fromPosition, false)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough level, level required 1200.")
    doSendMagicEffect(position, CONST_ME_MAGIC_BLUE)
    return true
    end

if getPlayerStorageValue(cid, PlayerStorageKeys.pirat_island_enter) >= 1 then
doTeleportThing(cid, {x = 195, y = 1203, z = 2})
else
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to done with Destma first to can enter here.")
end

    return true
end