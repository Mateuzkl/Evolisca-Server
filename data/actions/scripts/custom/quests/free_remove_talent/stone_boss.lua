function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isPlayer(cid) then
if getPlayerStorageValue(cid, PlayerStorageKeys.free_talent_quest_reward_done) >= 1 then
     doTeleportThing(cid, {x = 17031, y = 16750, z = 6}, true)
     doSendMagicEffect(getPlayerPosition(cid), 10)
 else
     doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to complete this quest first in order to pass through here.")
     doSendMagicEffect(getPlayerPosition(cid), 2)
 end
end
    return true
end
