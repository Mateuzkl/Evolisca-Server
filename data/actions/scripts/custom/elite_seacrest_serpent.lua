function onUse(cid, item, fromPosition, itemEx, toPosition)
    if getPlayerStorageValue(cid, PlayerStorageKeys.threads_npc_missions) == 1 then
        doPlayerAddItem(cid, 32643, 1)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have found a red energy ball.")
        doTeleportThing(cid, {x = 5938, y = 2988, z = 8})
        doGratz(cid)
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have already used this before.")
    end
    return true
end
