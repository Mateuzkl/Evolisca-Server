function onStepIn(cid, item, position, fromPosition)
          if(not isPlayer(cid)) then
        return false
    end
    local done_quest = getCreatureStorage(cid, PlayerStorageKeys.amulet_1k_quest_check)
    if(done_quest >= 1) then
        doSendMagicEffect({x = 2207, y = 227, z = 7}, CONST_ME_TELEPORT)
        doTeleportThing(cid, {x = 2207, y = 227, z = 7}, true)
        return true
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    doTeleportThing(cid, fromPosition, false)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "First, pay the fee using the ball, and then defeat the boss located at the pole.")
    return false
end
