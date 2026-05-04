function onStepIn(cid, item, position, fromPosition)
  local door_done = getCreatureStorage(cid, PlayerStorageKeys.invis_quest_door_check)
  if(door_done >= 1) then --do
  doSendMagicEffect(thingPos(item.uid), CONST_ME_MAGICSPHERE)       
  doTeleportThing(cid, {x = 465, y = 1240, z = 7})
else
  doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to acquire permission from the lion's statue emblem located below.")
  doTeleportThing(cid, fromPosition)
  end
  return true
end